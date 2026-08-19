function probability=experiment49_fast_fitcnet_probability(classifier,X)
%EXPERIMENT49_FAST_FITCNET_PROBABILITY Matrix-only fitcnet inference.
X=double(X); mu=classifier.Mu; sigma=classifier.Sigma;
if ~isempty(mu)
    sigma(sigma==0)=1; X=(X-mu)./sigma;
end
weights=classifier.LayerWeights; biases=classifier.LayerBiases; values=X;
for k=1:numel(weights)
    values=values*weights{k}'+biases{k}';
    if k<numel(weights)
        activation=string(classifier.Activations);
        if numel(activation)>1, activation=activation(k); end
        switch activation
            case "relu", values=max(values,0);
            case "tanh", values=tanh(values);
            case "sigmoid", values=1./(1+exp(-values));
            case "none"
            otherwise, error('Unsupported fitcnet activation: %s',activation);
        end
    end
end
values=values-max(values,[],2); scores=exp(values); scores=scores./sum(scores,2);
probability=scores(:,classifier.ClassNames==1);
probability=min(max(probability,1e-7),1-1e-7);
end
