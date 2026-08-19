function values=experiment57_probability_features(probability,proposals)
%EXPERIMENT57_PROBABILITY_FEATURES Observable interval posterior distribution.
p=double(probability(:)); q=[.10,.25,.50,.75,.90,.95,.99]; levels=[.02,.05,.10,.15,.20,.30,.50];
if isempty(p), values=zeros(1,21); return; end
values=[log(numel(p)+1),mean(p),std(p),quantile(p,q),arrayfun(@(x) mean(p>=x),levels), ...
    mean(proposals.proposal_confidence),std(proposals.proposal_confidence), ...
    mean(proposals.window_count),max(proposals.window_count)];
end
