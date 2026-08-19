function cfg=experiment43_config(project_root)
%EXPERIMENT43_CONFIG Indexed radius-zero execution optimization.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment42_config(project_root); cfg.experiment_number=43;
cfg.models_root=fullfile(project_root,'models','experiment43');
cfg.results_root=fullfile(project_root,'results','experiment43');
cfg.tables_root=fullfile(cfg.results_root,'tables');
cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports');
cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints');
cfg.failed_models_root=fullfile(cfg.models_root,'failed_models');
cfg.src_root=fullfile(project_root,'src','experiment43');
cfg.backup_root=fullfile(project_root,'backups','before_experiment43');
cfg.runtime_gate=2; cfg.runtime_repetitions=3; cfg.score_tolerance=2e-5;
cfg.folders={cfg.models_root,cfg.tables_root,cfg.figures_root,cfg.reports_root, ...
    cfg.logs_root,cfg.checkpoint_root,cfg.failed_models_root,cfg.src_root, ...
    cfg.backup_root};
end
