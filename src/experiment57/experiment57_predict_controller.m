function gate=experiment57_predict_controller(model,X)
%EXPERIMENT57_PREDICT_CONTROLLER Predict and snap interval probability gate.
Z=(double(X)-model.feature_mean)./model.feature_scale;
if model.model_type=="ridge", raw_logit=model.target_mean+Z*model.coefficients; else, raw_logit=predict(model.regressor,Z); end
allowed=model.allowed_gates(:); grid=logit(allowed); gate=zeros(size(raw_logit));
for k=1:numel(raw_logit)
    [~,id]=min(abs(grid-raw_logit(k)));
    if isfield(model,'gate_index_offset'), id=min(max(id+model.gate_index_offset,1),numel(allowed)); end
    gate(k)=allowed(id);
end
end
function z=logit(p), p=min(max(double(p),1e-6),1-1e-6); z=log(p./(1-p)); end
