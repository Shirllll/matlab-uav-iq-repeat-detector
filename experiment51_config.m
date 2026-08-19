function cfg=experiment51_config(project_root)
%EXPERIMENT51_CONFIG Train-only stream score-distribution controller.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment50_config(project_root); cfg.experiment_number=51;
cfg.models_root=fullfile(project_root,'models','experiment51');
cfg.results_root=fullfile(project_root,'results','experiment51');
cfg.tables_root=fullfile(cfg.results_root,'tables');
cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports');
cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints');
cfg.failed_models_root=fullfile(cfg.models_root,'failed_models');
cfg.src_root=fullfile(project_root,'src','experiment51');
cfg.backup_root=fullfile(project_root,'backups','before_experiment51');
cfg.controller_streams_per_suite=20; cfg.controller_seed=2051; cfg.controller_folds=5;
cfg.controller_thresholds=[.01;.015;.02;.03;.04;.05;.06;.08;.10;.12;.15;.20;.30];
cfg.controller_lambdas=[0;1e-3;1e-2;1e-1;1;10;100];
cfg.runtime_gate=2; cfg.freeze_macro_f1_margin=.005;
cfg.folders={cfg.models_root,cfg.tables_root,cfg.figures_root,cfg.reports_root, ...
    cfg.logs_root,cfg.checkpoint_root,cfg.failed_models_root,cfg.src_root, ...
    cfg.backup_root};
end
