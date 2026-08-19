function detections=experiment60_nms_detections(proposals,probability,gate,iou_threshold)
%EXPERIMENT60_NMS_DETECTIONS Probability-ranked interval NMS.
keep=probability>=gate; rows=[proposals.start_index(keep),proposals.end_index(keep), ...
    probability(keep),proposals.window_count(keep)];
if isempty(rows), detections=zeros(0,4); return; end
[~,order]=sort(rows(:,3),'descend'); rows=rows(order,:); accepted=false(size(rows,1),1); intervals=zeros(0,2);
for k=1:size(rows,1)
    intersection=max(0,min(intervals(:,2),rows(k,2))-max(intervals(:,1),rows(k,1))+1);
    union=intervals(:,2)-intervals(:,1)+1+rows(k,2)-rows(k,1)+1-intersection;
    if isempty(intervals)||all(intersection./max(union,1)<iou_threshold)
        accepted(k)=true; intervals=[intervals;rows(k,1:2)]; %#ok<AGROW>
    end
end
detections=rows(accepted,:);
end
