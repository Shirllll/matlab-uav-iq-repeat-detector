function bundle=experiment73_load_release_bundle(project_root,cfg)
%EXPERIMENT73_LOAD_RELEASE_BUNDLE Load the complete frozen deployment state.
if nargin<1 || isempty(project_root), project_root=fileparts(fileparts(fileparts(mfilename('fullpath')))); end
if nargin<2 || isempty(cfg), cfg=experiment73_config(project_root); end
loaded=load(fullfile(project_root,'models','experiment42','shift_summary_matcher.mat'),'shift_summary_matcher');
bundle.matcher=loaded.shift_summary_matcher;
loaded=load(fullfile(project_root,'models','experiment49','candidate_oof_gates.mat'),'candidate');
bundle.candidate=loaded.candidate;
bundle.compiled=experiment64_compile_scorer(bundle.matcher,bundle.candidate);
loaded=load(fullfile(cfg.models_root,'nested_interval_controller.mat'),'nested_controller');
bundle.controller=loaded.nested_controller;
loaded=load(fullfile(cfg.models_root,'robust_score_router.mat'),'router');
bundle.router=loaded.router;
end
