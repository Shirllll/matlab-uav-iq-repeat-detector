function result=detect_repeated_iq(raw_iq,stream_id)
%DETECT_REPEATED_IQ Run the frozen public repeated-I/Q detector.
%   RESULT=DETECT_REPEATED_IQ(RAW_IQ,STREAM_ID) accepts a numeric I/Q
%   vector and returns the frozen Experiment 82 deployment result.

if nargin<2 || strlength(string(stream_id))==0
    stream_id="user_stream";
end
validateattributes(raw_iq,{'numeric'},{'vector','nonempty','finite'}, ...
    mfilename,'raw_iq',1);
raw_iq=raw_iq(:);
assert(numel(raw_iq)>=512,'raw_iq must contain at least 512 samples.');

project_root=fileparts(mfilename('fullpath'));
addpath(project_root);
addpath(genpath(fullfile(project_root,'src')));

cfg=experiment82_config(project_root);
base=experiment40_config(project_root);
base.active_memory_edge_methods="causal_memory_family_k5_local_k3";
bundle=experiment73_load_release_bundle(project_root,cfg);
stream=table(string(stream_id),'VariableNames',{'stream_id'});
result=experiment78_deploy_stream(raw_iq,stream,bundle,base,cfg);
end

