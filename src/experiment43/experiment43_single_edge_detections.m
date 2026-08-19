function detections=experiment43_single_edge_detections(pair_matrix,scores,threshold,cfg)
%EXPERIMENT43_SINGLE_EDGE_DETECTIONS Equivalent indexed single-edge union.
coordinates=double(pair_matrix(:,1:4)); scores=double(scores(:));
selected=isfinite(scores) & scores>=threshold;
if ~any(selected), detections=zeros(0,4); return; end
edge_scores=scores(selected);
endpoints=[coordinates(selected,1:2);coordinates(selected,3:4)];
endpoint_scores=[edge_scores;edge_scores];
[windows,~,window_id]=unique(endpoints,'rows');
window_scores=accumarray(window_id,endpoint_scores,[],@max);
clusters=cumsum([1;diff(windows(:,1))>cfg.maximum_window_gap]);
starts=accumarray(clusters,windows(:,1),[],@min);
ends=accumarray(clusters,windows(:,2),[],@max);
confidence=accumarray(clusters,window_scores,[],@max);
counts=accumarray(clusters,1);
keep=counts>=cfg.minimum_interval_windows;
if ~any(keep), detections=zeros(0,4); return; end
detections=merge_intervals([starts(keep),ends(keep),confidence(keep),counts(keep)]);
end

function output=merge_intervals(rows)
rows=sortrows(rows,1); output=zeros(0,4);
for k=1:size(rows,1)
    row=rows(k,:);
    if isempty(output), output=row; continue; end
    intersection=max(0,min(output(:,2),row(2))-max(output(:,1),row(1))+1);
    union=output(:,2)-output(:,1)+1+row(2)-row(1)+1-intersection;
    index=find(intersection./max(union,1)>=.30 | abs(output(:,1)-row(1))<=512,1);
    if isempty(index), output=[output;row]; %#ok<AGROW>
    else
        output(index,1)=min(output(index,1),row(1));
        output(index,2)=max(output(index,2),row(2));
        output(index,3)=max(output(index,3),row(3));
        output(index,4)=max(output(index,4),row(4));
    end
end
end
