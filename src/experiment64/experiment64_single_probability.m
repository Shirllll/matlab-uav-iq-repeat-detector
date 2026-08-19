function probability=experiment64_single_probability(model,X)
%EXPERIMENT64_SINGLE_PROBABILITY Single-precision fitcnet forward pass.
values=single(X); if ~isempty(model.mu), values=(values-model.mu)./model.sigma; end
for k=1:numel(model.weights)
    values=values*model.weights{k}'+model.biases{k}';
    if k<numel(model.weights)
        activation=model.activations; if numel(activation)>1, activation=activation(k); end
        switch activation
            case "relu", values=max(values,0);
            case "tanh", values=tanh(values);
            case "sigmoid", values=1./(1+exp(-values));
            case "none"
            otherwise, error('Unsupported activation %s',activation);
        end
    end
end
values=values-max(values,[],2); scores=exp(values); scores=scores./sum(scores,2);
probability=scores(:,model.positive_index); probability=min(max(probability,single(1e-7)),single(1-1e-7));
end
