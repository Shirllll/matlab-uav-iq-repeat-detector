function cfg=experiment50_config(project_root)
%EXPERIMENT50_CONFIG Train-only graph-support adaptive acceptance.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment49_config(project_root); cfg.experiment_number=50;
cfg.models_root=fullfile(project_root,'models','experiment50');
cfg.results_root=fullfile(project_root,'results','experiment50');
cfg.tables_root=fullfile(cfg.results_root,'tables');
cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports');
cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints');
cfg.failed_models_root=fullfile(cfg.models_root,'failed_models');
cfg.src_root=fullfile(project_root,'src','experiment50');
cfg.backup_root=fullfile(project_root,'backups','before_experiment50');
cfg.training_streams_per_suite=12; cfg.strategy_seed=2050;
cfg.runtime_gate=2; cfg.freeze_macro_f1_margin=.005;
cfg.folders={cfg.models_root,cfg.tables_root,cfg.figures_root,cfg.reports_root, ...
    cfg.logs_root,cfg.checkpoint_root,cfg.failed_models_root,cfg.src_root, ...
    cfg.backup_root};
end
