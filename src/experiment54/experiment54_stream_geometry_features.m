function [features,names]=experiment54_stream_geometry_features(edges,scores,n_samples,cfg)
%EXPERIMENT54_STREAM_GEOMETRY_FEATURES Label-free normalized edge geometry.
[base,base_names]=experiment51_stream_score_features(scores); scores=double(scores(:)); edges=double(edges(:,1:4));
assert(size(edges,1)==numel(scores),'Edge and score counts differ.'); n_samples=max(double(n_samples),1);
len_a=max(edges(:,2)-edges(:,1)+1,1)/n_samples; len_b=max(edges(:,4)-edges(:,3)+1,1)/n_samples;
center_a=(edges(:,1)+edges(:,2))/2; center_b=(edges(:,3)+edges(:,4))/2;
lag=abs(center_b-center_a)/n_samples; span=(max(edges(:,2),edges(:,4))-min(edges(:,1),edges(:,3))+1)/n_samples;
duration=(len_a+len_b)/2; direction=double(center_b>=center_a);
global_values=geometry_summary(lag,span,duration,direction);
global_names=["global_lag_mean","global_lag_std","global_lag_q50","global_lag_q90", ...
    "global_span_mean","global_span_std","global_span_q50","global_span_q90", ...
    "global_duration_mean","global_forward_fraction"];
anchor_values=zeros(1,10*numel(cfg.geometry_anchor_levels)); anchor_names=strings(1,numel(anchor_values)); at=0;
for k=1:numel(cfg.geometry_anchor_levels)
    level=cfg.geometry_anchor_levels(k); selected=isfinite(scores)&scores>=level; q_scores=scores(selected);
    if any(selected)
        g=geometry_summary(lag(selected),span(selected),duration(selected),direction(selected));
        values=[log(sum(selected)+1),mean(selected),mean(q_scores),std(q_scores),g(1),g(2),g(4),g(5),g(6),g(8)];
    else
        values=zeros(1,10);
    end
    label=replace(compose('%.3g',level),'.','p'); local=["log_count","fraction","score_mean","score_std", ...
        "lag_mean","lag_std","lag_q90","span_mean","span_std","span_q90"];
    ids=at+(1:10); anchor_values(ids)=values; anchor_names(ids)="anchor_"+label+"_"+local; at=at+10;
end
features=[base,global_values,anchor_values]; names=[base_names,global_names,anchor_names];
names=string(matlab.lang.makeValidName(cellstr(names)));
assert(all(isfinite(features)),'Non-finite Experiment 54 feature.');
end

function g=geometry_summary(lag,span,duration,direction)
if isempty(lag), g=zeros(1,10); return; end
g=[mean(lag),std(lag),quantile(lag,.5),quantile(lag,.9),mean(span),std(span), ...
    quantile(span,.5),quantile(span,.9),mean(duration),mean(direction)];
end
