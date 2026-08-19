function output=experiment72_score_stream(raw,stream,matcher,candidate,compiled,base,cfg)
%EXPERIMENT72_SCORE_STREAM Stride approximation with selective exact double path.
timer=tic; p=experiment36_deployment_parameters(); graph=extract_experiment40_memory_edge_stream(raw,stream,p,base); edges=graph.method_edges{1};
stats=edge_stats(edges,base); ids=repmat(stream.stream_id,size(edges,1),1); z=single(experiment40_apply_normalizer(stats,compiled.normalizer,ids));
[invariant,tokens,wa,wb]=experiment49_prepare_edge_features(raw,edges,compiled.encoder_parameters,cfg,1024); invariant_single=single(invariant);
tokens=single(tokens); tokens=tokens./sqrt(sum(tokens.^2,2)+single(1e-6)); approx_shift=radius_features(tokens,wa,wb,1:2:size(tokens,1));
scores=double(score_single(compiled,approx_shift,z,invariant_single)); refine=scores>=.001;
if any(refine)
    exact_shift=radius_features(tokens,wa(refine),wb(refine),1:size(tokens,1));
    scores(refine)=score_double(matcher,candidate,exact_shift,z(refine,:),invariant(refine,:));
end
output=struct('edges',edges,'scores',scores,'seconds',toc(timer),'candidate_edges',size(edges,1),'refined_fraction',mean(refine));
end

function scores=score_double(matcher,candidate,shift,z,invariant)
names=string(cellfun(@(q)q.name,candidate.models,'UniformOutput',false)); gate_model=candidate.models{find(names=="mlp8_gate",1)};
base_raw=experiment49_fast_fitcnet_probability(matcher.classifier,double([shift;z']')); base_logit=logit_double(base_raw);
v2=experiment49_fast_fitcnet_probability(candidate.sampled_expert.classifier,[invariant,z]); v2_logit=logit_double(v2);
v3=experiment49_fast_fitcnet_probability(candidate.natural_expert.classifier,[base_logit,shift',z,invariant]); v3_logit=logit_double(v3);
gate_features=[base_logit,v2_logit,v3_logit,abs(v3_logit-v2_logit),invariant,z]; gate=experiment49_fast_fitcnet_probability(gate_model.classifier,gate_features);
v2_fused=.25*base_logit+.75*v2_logit+gate_model.prior_offset; v3_fused=.5*base_logit+.5*v3_logit+gate_model.prior_offset;
scores=1./(1+exp(-max(min((1-gate).*v2_fused+gate.*v3_fused,40),-40)));
end

function scores=score_single(compiled,shift,z,invariant)
base_raw=experiment64_single_probability(compiled.base,[shift;z']'); base_logit=logit_single(base_raw);
v2=experiment64_single_probability(compiled.sampled,[invariant,z]); v2_logit=logit_single(v2);
v3=experiment64_single_probability(compiled.natural,[base_logit,shift',z,invariant]); v3_logit=logit_single(v3);
gate_features=[base_logit,v2_logit,v3_logit,abs(v3_logit-v2_logit),invariant,z]; gate=experiment64_single_probability(compiled.gate,gate_features);
v2_fused=single(.25)*base_logit+single(.75)*v2_logit+compiled.prior_offset; v3_fused=single(.5)*base_logit+single(.5)*v3_logit+compiled.prior_offset;
scores=1./(1+exp(-max(min((1-gate).*v2_fused+gate.*v3_fused,single(40)),single(-40))));
end

function features=radius_features(tokens,ia,ib,positions)
ia=double(ia(:)); ib=double(ib(:)); channels=size(tokens,2); windows=size(tokens,3); edges=numel(ia); sum_cos=zeros(edges,1,'single'); sum_sq=sum_cos; max_cos=-inf(edges,1,'single');
for p=positions, slice=reshape(tokens(p,:,:),channels,windows)'; cosine=sum(slice(ia,:).*slice(ib,:),2); sum_cos=sum_cos+cosine; sum_sq=sum_sq+cosine.^2; max_cos=max(max_cos,cosine); end
count=single(numel(positions)); mean_cos=sum_cos/count; std_cos=sqrt(max((sum_sq-count*mean_cos.^2)/max(count-1,1),0)); pooled=reshape(mean(tokens,1),channels,windows)';
numerator=sum(pooled(ia,:).*pooled(ib,:),2); denominator=sqrt(sum(pooled(ia,:).^2,2).*sum(pooled(ib,:).^2,2)); global_cos=numerator./max(denominator,single(1e-6));
zeros_edge=zeros(edges,1,'single'); features=[mean_cos,max_cos,std_cos,global_cos,mean_cos,zeros_edge,mean_cos,zeros_edge]';
end
function z=logit_single(p), p=min(max(p,single(1e-7)),single(1-1e-7)); z=log(p./(1-p)); end
function z=logit_double(p), p=min(max(double(p),1e-7),1-1e-7); z=log(p./(1-p)); end
function stats=edge_stats(edges,cfg)
shift=abs(mod(edges(:,1)-1,cfg.window_step)-mod(edges(:,3)-1,cfg.window_step))/cfg.window_step;
stats=[edges(:,7:11),edges(:,12),edges(:,12),edges(:,13),zeros(size(edges,1),1),ones(size(edges,1),1),shift,ones(size(edges,1),1),edges(:,16)];
end
