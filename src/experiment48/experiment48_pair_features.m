function features=experiment48_pair_features(a,b,ia,ib,scales)
%EXPERIMENT48_PAIR_FEATURES Scale-hypothesis similarities of descriptors.
% A/B are descriptor structs. IA/IB optionally index windows for full graphs.
if nargin<3 || isempty(ia), ia=(1:size(a.envelope,2))'; end
if nargin<4 || isempty(ib), ib=(1:size(b.envelope,2))'; end
if nargin<5, scales=single([.94,.97,1,1.03,1.06]); end
ia=double(ia(:)); ib=double(ib(:)); scales=single(scales(:)');
families={'envelope','spectrum','autocorrelation'};
features=zeros(numel(ia),numel(families)*(numel(scales)+4),'single'); cursor=0;
for f=1:numel(families)
    left=a.(families{f}); right=b.(families{f}); sims=zeros(numel(ia),numel(scales),'single');
    for s=1:numel(scales)
        warped=warp_columns(right,scales(s),strcmp(families{f},'spectrum'));
        sims(:,s)=sum(left(:,ia).*warped(:,ib),1)';
    end
    [best,best_id]=max(sims,[],2); center=find(scales==1,1);
    if isempty(center), [~,center]=min(abs(scales-1)); end
    features(:,cursor+(1:numel(scales)))=sims; cursor=cursor+numel(scales);
    features(:,cursor+(1:4))=[sims(:,center),best,mean(sims,2), ...
        single(best_id-center)/single(max(numel(scales)-1,1))]; cursor=cursor+4;
end
end

function warped=warp_columns(values,scale,centered)
n=size(values,1); target=single((1:n)');
if centered
    origin=single((n+1)/2); source=origin+(target-origin)/scale;
else
    source=single(1)+(target-single(1))/scale;
end
lo=floor(source); hi=lo+1; alpha=source-lo;
valid=lo>=1 & hi<=n; warped=zeros(size(values),'single');
if any(valid)
    warped(valid,:)=(single(1)-alpha(valid)).*values(lo(valid),:)+ ...
        alpha(valid).*values(hi(valid),:);
end
warped=warped-mean(warped,1);
warped=warped./sqrt(sum(warped.^2,1)+single(1e-6));
end
