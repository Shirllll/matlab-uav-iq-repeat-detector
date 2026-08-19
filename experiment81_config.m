function cfg=experiment81_config(project_root)
%EXPERIMENT81_CONFIG Evidence-supported recall safety merge.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment79_config(project_root); cfg.experiment_number=81;
cfg.models_root=fullfile(project_root,'models','experiment81'); cfg.results_root=fullfile(project_root,'results','experiment81');
cfg.tables_root=fullfile(cfg.results_root,'tables'); cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints');
cfg.recall_merge_min_confidence=.15; cfg.recall_merge_min_windows=3;
cfg.folders={cfg.models_root,cfg.tables_root,cfg.logs_root,cfg.checkpoint_root};
end
