function output=extract_experiment40_memory_edge_stream(raw_iq,stream,p,cfg)
%EXTRACT_EXPERIMENT40_MEMORY_EDGE_STREAM Causal fixed-budget long-memory edges.
% The deployment state contains compact features for arrived windows only.
% Similarities are evaluated in blocks and no persistent N-by-N matrix exists.

starts=(1:cfg.window_step:(numel(raw_iq)-cfg.window_length+1))';
ends=starts+cfg.window_length-1;
n=numel(starts); L=cfg.window_length;
% Deterministic compact sketches keep the causal memory bounded. Eight
% interleaved phases are averaged rather than selecting a single phase.
sketch_bins=64; group_size=L/sketch_bins;
assert(group_size==floor(group_size),'Window length must divide sketch size.');
phase=(-1).^(0:group_size-1);
base_sketch=complex(zeros(n,sketch_bins));
envelope_sketch=zeros(n,sketch_bins);
coarse=zeros(n,32); energy=zeros(n,1);
fft_edges=round(linspace(1,L+1,33)); feature_seconds=0;

methods=cfg.memory_edge_methods;
if isfield(cfg,'active_memory_edge_methods'), methods=cfg.active_memory_edge_methods; end
method_count=numel(methods);
parts=cell(method_count,ceil(n/64)); proposal_seconds=zeros(method_count,1);
block_size=64; block_number=0; eligible_pair_count=0;
for first=1:block_size:n
    block_number=block_number+1; current=first:min(n,first+block_size-1);
    % Only the just-arrived block is read. Future windows are not touched.
    feature_timer=tic;
    windows=double(raw_iq(starts(current)+(0:L-1)));
    energy(current)=sqrt(sum(abs(windows).^2,2));
    normalized=windows./max(energy(current),cfg.robust_epsilon);
    env=abs(windows); env=env-mean(env,2);
    envelope=env./max(sqrt(sum(env.^2,2)),cfg.robust_epsilon);
    for b=1:sketch_bins
        ids=b:sketch_bins:L;
        base_sketch(current,b)=normalized(:,ids)*phase(:)/sqrt(group_size);
        envelope_sketch(current,b)=mean(envelope(:,ids),2);
    end
    base_sketch(current,:)=base_sketch(current,:)./max( ...
        sqrt(sum(abs(base_sketch(current,:)).^2,2)),cfg.robust_epsilon);
    envelope_sketch(current,:)=envelope_sketch(current,:)./max( ...
        sqrt(sum(envelope_sketch(current,:).^2,2)),cfg.robust_epsilon);
    values=fft(windows,[],2);
    for b=1:32
        coarse(current,b)=mean(abs(values(:,fft_edges(b):fft_edges(b+1)-1)),2);
    end
    coarse(current,:)=log1p(coarse(current,:));
    coarse(current,:)=coarse(current,:)-mean(coarse(current,:),2);
    coarse(current,:)=coarse(current,:)./max( ...
        sqrt(sum(coarse(current,:).^2,2)),cfg.robust_epsilon);
    feature_seconds=feature_seconds+toc(feature_timer);
    max_prior=current(end)-1;
    if max_prior<1, continue; end
    prior=1:max_prior;
    distance=starts(current)-ends(prior)';
    eligible=distance>=cfg.remote_separation;
    eligible_pair_count=eligible_pair_count+nnz(eligible);
    base_score=abs(base_sketch(current,:)*base_sketch(prior,:)');
    envelope_score=abs(envelope_sketch(current,:)*envelope_sketch(prior,:)');
    fft_score=abs(coarse(current,:)*coarse(prior,:)');
    energy_score=min(energy(current),energy(prior)')./max( ...
        max(energy(current),energy(prior)'),cfg.robust_epsilon);
    scores=cat(3,base_score,envelope_score,fft_score,energy_score);
    scores(repmat(~eligible,1,1,4))=-inf;
    for m=1:method_count
        t=tic; [k,local_k]=parse_budgets(methods(m));
        selected=false(size(eligible)); family_rank=zeros(size(eligible));
        support=zeros(size(eligible));
        family_values=zeros([size(eligible),4]);
        for family=1:4
            family_score=scores(:,:,family);
            family_values(:,:,family)=family_score;
            family_selected=false(size(eligible));
            [sorted,order]=sort(family_score,2,'descend');
            for row=1:numel(current)
                valid_count=min(k,nnz(isfinite(sorted(row,:))));
                if valid_count==0, continue; end
                cols=order(row,1:valid_count);
                linear=sub2ind(size(eligible),repmat(row,1,valid_count),cols);
                selected(linear)=true; family_selected(linear)=true;
                new_rank=1:valid_count;
                old=family_rank(linear); old(old==0)=inf;
                family_rank(linear)=min(old,new_rank);
            end
            if local_k>0
                local_score=family_score;
                local_score(distance>p.history_length)=-inf;
                [local_sorted,local_order]=sort(local_score,2,'descend');
                for row=1:numel(current)
                    valid_count=min(local_k,nnz(isfinite(local_sorted(row,:))));
                    if valid_count==0, continue; end
                    cols=local_order(row,1:valid_count);
                    linear=sub2ind(size(eligible),repmat(row,1,valid_count),cols);
                    selected(linear)=true; family_selected(linear)=true;
                    new_rank=1:valid_count;
                    old=family_rank(linear); old(old==0)=inf;
                    family_rank(linear)=min(old,new_rank);
                end
            end
            support=support+family_selected;
        end
        [row,col]=find(selected);
        if isempty(row), proposal_seconds(m)=proposal_seconds(m)+toc(t); continue; end
        linear=sub2ind(size(selected),row,col);
        chosen=zeros(numel(row),16);
        chosen(:,1)=starts(current(row)); chosen(:,2)=ends(current(row));
        chosen(:,3)=starts(prior(col)); chosen(:,4)=ends(prior(col));
        chosen(:,5)=family_rank(linear); chosen(:,6)=family_rank(linear);
        for family=1:4
            v=family_values(:,:,family); chosen(:,6+family)=v(linear);
        end
        chosen(:,11)=max(chosen(:,7:10),[],2);
        chosen(:,12)=family_rank(linear); chosen(:,13)=support(linear);
        chosen(:,14)=0; chosen(:,15)=0; chosen(:,16)=1;
        parts{m,block_number}=chosen;
        proposal_seconds(m)=proposal_seconds(m)+toc(t);
    end
end

method_edges=cell(method_count,1); edge_count=zeros(method_count,1);
for m=1:method_count
    rows=vertcat(parts{m,:});
    if isempty(rows), rows=zeros(0,16); end
    [~,keep]=unique(rows(:,1:4),'rows','stable'); rows=rows(keep,:);
    method_edges{m}=rows; edge_count(m)=size(rows,1);
end
runtime=table(methods,edge_count, ...
    repmat(feature_seconds,method_count,1),proposal_seconds, ...
    repmat(eligible_pair_count,method_count,1), ...
    'VariableNames',{'method','candidate_edge_count','window_feature_seconds', ...
    'edge_proposal_seconds','eligible_pair_count'});
output=struct('stream_id',stream.stream_id, ...
    'method_names',methods,'method_edges',{method_edges}, ...
    'runtime',runtime,'column_names',["start_a","end_a","start_b","end_b", ...
    "combined_rank_a","combined_rank_b","base_score","envelope_score", ...
    "fft_score","energy_score","combined_score","bidirectional_rank", ...
    "score_family_support_count","is_neighbor_expansion","is_bridge", ...
    "boundary_context_available"]);
end

function [k,local_k]=parse_budgets(method)
token=regexp(char(method),'family_k(\d+)','tokens','once');
assert(~isempty(token),'Unable to parse memory proposal budget: %s',method);
k=str2double(token{1}); local_k=0;
local=regexp(char(method),'local_k(\d+)$','tokens','once');
if ~isempty(local), local_k=str2double(local{1}); end
end
