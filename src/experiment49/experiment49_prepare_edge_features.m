function [invariant,tokens,ia,ib]=experiment49_prepare_edge_features(raw,edges,p,cfg,batch)
%EXPERIMENT49_PREPARE_EDGE_FEATURES Shared window gather for descriptors and encoder.
if nargin<5, batch=64; end
windows=unique([edges(:,1:2);edges(:,3:4)],'rows','stable');
[~,ia]=ismember(edges(:,1:2),windows,'rows'); [~,ib]=ismember(edges(:,3:4),windows,'rows');
complex_values=single(raw(windows(:,1)+(0:cfg.window_length-1)).');
% Experiment 48's indexed descriptor path used conjugate transpose, while
% the neural encoder consumed the original I/Q orientation. Preserve both
% frozen semantics after sharing the raw window gather.
d=experiment49_window_descriptors(conj(complex_values),cfg.descriptor_bins,cfg.autocorrelation_lags);
invariant=experiment48_pair_features(d,d,ia,ib,cfg.scale_hypotheses);
n=size(complex_values,2); i=real(complex_values); q=imag(complex_values);
i=(i-mean(i,1))./max(std(i,0,1),single(1e-6));
q=(q-mean(q,1))./max(std(q,0,1),single(1e-6));
values=zeros(cfg.window_length,2,n,'single');
values(:,1,:)=reshape(i,cfg.window_length,1,n); values(:,2,:)=reshape(q,cfg.window_length,1,n);
tokens=zeros(32,48,n,'single'); for first=1:batch:n
    ids=first:min(n,first+batch-1);
    tokens(:,:,ids)=extractdata(experiment41_corr_encode(p,dlarray(values(:,:,ids))));
end
end
