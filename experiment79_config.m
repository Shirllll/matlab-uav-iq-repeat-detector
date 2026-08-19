function cfg=experiment79_config(project_root)
%EXPERIMENT79_CONFIG High-confidence recall-safety merge.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment78_config(project_root); cfg.experiment_number=79;
cfg.models_root=fullfile(project_root,'models','experiment79'); cfg.results_root=fullfile(project_root,'results','experiment79');
cfg.tables_root=fullfile(cfg.results_root,'tables'); cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints'); cfg.recall_merge_min_confidence=.15;
cfg.src_root=fullfile(project_root,'src','experiment78');
cfg.folders={cfg.models_root,cfg.tables_root,cfg.logs_root,cfg.checkpoint_root};
end
