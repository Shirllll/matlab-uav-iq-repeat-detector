function proposals=experiment66_union_proposals_fast(edges,scores,thresholds,n_samples,cfg)
%EXPERIMENT66_UNION_PROPOSALS_FAST Shared-geometry exact union proposals.
coordinates=double(edges(:,1:4)); scores=double(scores(:)); n_samples=max(double(n_samples),1);
center_a=(coordinates(:,1)+coordinates(:,2))/2; center_b=(coordinates(:,3)+coordinates(:,4))/2;
lag=abs(center_b-center_a)/n_samples; span=(max(coordinates(:,2),coordinates(:,4))-min(coordinates(:,1),coordinates(:,3))+1)/n_samples;
feature_names=names(); parts=cell(numel(thresholds),1);
for t=1:numel(thresholds)
    threshold=thresholds(t); detections=experiment43_single_edge_detections(edges,scores,threshold,cfg);
    values=zeros(size(detections,1),numel(feature_names)); support_levels=[.04,.05,.06,.08,.10,.12,.15,.20];
    for k=1:size(detections,1)
        lo=detections(k,1)-cfg.maximum_window_gap; hi=detections(k,2)+cfg.maximum_window_gap;
        incident=(center_a>=lo&center_a<=hi)|(center_b>=lo&center_b<=hi); selected=incident&isfinite(scores)&scores>=threshold;
        q=scores(selected); q_lag=lag(selected); q_span=span(selected); internal=selected&center_a>=lo&center_a<=hi&center_b>=lo&center_b<=hi;
        supports=arrayfun(@(x) mean(q>=x),support_levels);
        values(k,:)=[(detections(k,2)-detections(k,1)+1)/n_samples,detections(k,3),log(detections(k,4)+1), ...
            log(sum(selected)+1),mean(internal(selected)),mean(q),std(q),quantile(q,.5),quantile(q,.75),quantile(q,.9), ...
            max(q),mean(q_lag),std(q_lag),quantile(q_lag,.9),mean(q_span),std(q_span),quantile(q_span,.9),supports];
    end
    parts{t}=[array2table([detections(:,1:4),zeros(size(detections,1),2)], ...
        'VariableNames',{'start_index','end_index','confidence','window_count','label','max_iou'}), ...
        array2table(values,'VariableNames',cellstr(feature_names))];
    parts{t}.source_threshold(:)=threshold;
end
proposals=vertcat(parts{:});
end
function n=names()
n=["relative_interval_length","proposal_confidence","log_window_count","log_incident_edges", ...
    "internal_edge_fraction","incident_score_mean","incident_score_std","incident_score_q50", ...
    "incident_score_q75","incident_score_q90","incident_score_max","lag_mean","lag_std","lag_q90", ...
    "span_mean","span_std","span_q90","support_ge_004","support_ge_005","support_ge_006", ...
    "support_ge_008","support_ge_010","support_ge_012","support_ge_015","support_ge_020"];
end
