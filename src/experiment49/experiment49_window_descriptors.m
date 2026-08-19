function descriptors=experiment49_window_descriptors(values,bins,lags)
%EXPERIMENT49_WINDOW_DESCRIPTORS FFT-equivalent phase-invariant descriptors.
if nargin<2, bins=64; end
if nargin<3, lags=64; end
if ~isreal(values)
    x=single(values);
else
    x=complex(single(reshape(values(:,1,:),size(values,1),[])), ...
        single(reshape(values(:,2,:),size(values,1),[])));
end
x=x-mean(x,1); x=x./sqrt(sum(abs(x).^2,1)+single(1e-6));
[L,n]=size(x); assert(mod(L,bins)==0,'Window length must divide descriptor bins.');
group=L/bins;
envelope=reshape(abs(x),group,bins,n); envelope=squeeze(mean(envelope,1));
if n==1, envelope=reshape(envelope,bins,1); end
envelope=normalize_columns(log1p(single(8)*envelope));
power=abs(fftshift(fft(x,[],1),1)).^2;
spectrum=reshape(power,group,bins,n); spectrum=squeeze(mean(spectrum,1));
if n==1, spectrum=reshape(spectrum,bins,1); end
spectrum=normalize_columns(log1p(single(L)*spectrum));
frequency=fft(x,2*L,1); correlation=ifft(abs(frequency).^2,[],1);
autocorrelation=abs(single(correlation(2:lags+1,:)));
autocorrelation=normalize_columns(log1p(single(16)*autocorrelation));
descriptors=struct('envelope',envelope,'spectrum',spectrum, ...
    'autocorrelation',autocorrelation);
end

function x=normalize_columns(x)
x=x-mean(x,1); x=x./sqrt(sum(x.^2,1)+single(1e-6));
end
