function cfg=experiment44_config(project_root)
%EXPERIMENT44_CONFIG Full-candidate prior and bridge calibration audit.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment43_config(project_root); cfg.experiment_number=44;
cfg.models_root=fullfile(project_root,'models','experiment44');
cfg.results_root=fullfile(project_root,'results','experiment44');
cfg.tables_root=fullfile(cfg.results_root,'tables');
cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports');
cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints');
cfg.failed_models_root=fullfile(cfg.models_root,'failed_models');
cfg.src_root=fullfile(project_root,'src','experiment44');
cfg.backup_root=fullfile(project_root,'backups','before_experiment44');
cfg.diagnostic_thresholds=[.9;.95;.97;.98;.99;.995;.999];
cfg.calibration_thresholds=(.3:.1:.9)'; cfg.calibration_seed=2044;
cfg.folders={cfg.models_root,cfg.tables_root,cfg.figures_root,cfg.reports_root, ...
    cfg.logs_root,cfg.checkpoint_root,cfg.failed_models_root,cfg.src_root, ...
    cfg.backup_root};
end
