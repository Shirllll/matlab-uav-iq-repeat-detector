function output=experiment78_deploy_stream(raw,stream,bundle,base,cfg)
%EXPERIMENT78_DEPLOY_STREAM Add uncovered frozen fixed detections for recall.
output=experiment73_deploy_stream(raw,stream,bundle,base,cfg);
if ~output.choose_fixed && ~isempty(output.baseline_detections)
    candidate=output.detections; baseline=output.baseline_detections;
    add=baseline(:,3)>=cfg.recall_merge_min_confidence & ...
        baseline(:,4)>=cfg.recall_merge_min_windows;
    for k=1:size(baseline,1)
        if ~add(k), continue; end
        if isempty(candidate), break; end
        intersection=max(0,min(baseline(k,2),candidate(:,2))-max(baseline(k,1),candidate(:,1))+1);
        union=baseline(k,2)-baseline(k,1)+1+candidate(:,2)-candidate(:,1)+1-intersection;
        add(k)=all(intersection./max(union,1)<cfg.recall_merge_iou);
    end
    output.detections=[candidate;baseline(add,:)];
    if ~isempty(output.detections), [~,order]=sort(output.detections(:,1)); output.detections=output.detections(order,:); end
    output.detection_count=size(output.detections,1);
    output.recall_safety_added=sum(add);
else
    output.recall_safety_added=0;
end
end
