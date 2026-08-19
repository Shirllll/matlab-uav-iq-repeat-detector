function cfg=experiment47_config(project_root)
%EXPERIMENT47_CONFIG Pair-label and window-geometry audit.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment46_config(project_root); cfg.experiment_number=47;
cfg.models_root=fullfile(project_root,'models','experiment47');
cfg.results_root=fullfile(project_root,'results','experiment47');
cfg.tables_root=fullfile(cfg.results_root,'tables');
cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports');
cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints');
cfg.failed_models_root=fullfile(cfg.models_root,'failed_models');
cfg.src_root=fullfile(project_root,'src','experiment47');
cfg.backup_root=fullfile(project_root,'backups','before_experiment47');
cfg.canonical_offset_tolerance=256; cfg.retrain_if_time_scale_flip_rate=.05;
cfg.folders={cfg.models_root,cfg.tables_root,cfg.figures_root,cfg.reports_root, ...
    cfg.logs_root,cfg.checkpoint_root,cfg.failed_models_root,cfg.src_root, ...
    cfg.backup_root};
end
