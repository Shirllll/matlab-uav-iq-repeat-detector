function Z=experiment40_apply_normalizer(X,normalizer,source_ids)
%EXPERIMENT40_APPLY_NORMALIZER Apply frozen expanded-edge normalization.

X=double(X); X(~isfinite(X))=0; method=string(normalizer.method);
switch method
    case "global_robust_mad"
        Z=(X-normalizer.location)./normalizer.scale;
    case {"rank_quantile","per_score_family_rank"}
        Z=zeros(size(X));
        for f=1:size(X,2)
            [knots,where]=unique(normalizer.quantile_x(:,f),'stable');
            targets=normalizer.quantile_z(where)';
            if numel(knots)<2
                Z(:,f)=0;
            else
                Z(:,f)=interp1(knots,targets,X(:,f),'linear','extrap');
                Z(:,f)=max(min(Z(:,f),normalizer.quantile_z(end)), ...
                    normalizer.quantile_z(1));
            end
        end
        if method=="per_score_family_rank", Z=normcdf(Z); end
    case "per_source_rank"
        if nargin<3 || isempty(source_ids)
            source_ids=repmat("single_source",size(X,1),1);
        end
        source_ids=string(source_ids); Z=zeros(size(X));
        [groups,~]=findgroups(source_ids);
        for g=reshape(unique(groups),1,[])
            rows=find(groups==g); count=numel(rows);
            for f=1:size(X,2)
                [~,order]=sort(X(rows,f),'ascend'); ranks=zeros(count,1);
                ranks(order)=(1:count)';
                Z(rows,f)=norminv(.005+.99*(ranks-.5)/count);
            end
        end
    otherwise
        error('Unknown Experiment 40 normalization: %s',method);
end
Z(~isfinite(Z))=0;
end
