function [features,names]=experiment51_stream_score_features(scores)
%EXPERIMENT51_STREAM_SCORE_FEATURES Observable tail distribution only.
scores=double(scores(isfinite(scores))); scores=min(max(scores,0),1);
probabilities=[.50,.75,.90,.95,.975,.99,.995,.999];
q=quantile(scores,probabilities); sorted=sort(scores,'descend'); top_k=[10,50,100,200];
top_mean=zeros(1,numel(top_k)); top_std=top_mean;
for k=1:numel(top_k)
    values=sorted(1:min(top_k(k),numel(sorted))); top_mean(k)=mean(values); top_std(k)=std(values);
end
levels=[.01,.02,.05,.10,.20,.30]; fractions=arrayfun(@(x) mean(scores>=x),levels);
features=[log(max(numel(scores),1)),mean(scores),std(scores),q,top_mean,top_std,fractions];
names=["log_candidate_count","score_mean","score_std", ...
    "quantile_"+replace(string(probabilities),".","p"), ...
    "top_mean_"+string(top_k),"top_std_"+string(top_k), ...
    "fraction_above_"+replace(string(levels),".","p")];
end
