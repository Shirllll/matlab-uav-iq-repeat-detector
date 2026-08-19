function cfg=experiment60_config(project_root)
%EXPERIMENT60_CONFIG Multi-threshold union proposal classifier.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment59_config(project_root); cfg.experiment_number=60;
cfg.models_root=fullfile(project_root,'models','experiment60'); cfg.results_root=fullfile(project_root,'results','experiment60');
cfg.tables_root=fullfile(cfg.results_root,'tables'); cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports'); cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints'); cfg.failed_models_root=fullfile(cfg.models_root,'failed_models');
cfg.src_root=fullfile(project_root,'src','experiment60'); cfg.backup_root=fullfile(project_root,'backups','before_experiment60');
cfg.union_thresholds=[.02;.025;.03;.035;.04];
cfg.interval_probability_gates=[0;.001;.002;.005;.01;.02;.03;.05;.08;.10;.12;.15;.18;.20;.25;.30;.40;.50;.60;.70;.80;.90];
cfg.interval_learning_cycles=150; cfg.nms_iou_threshold=.50;
cfg.folders={cfg.models_root,cfg.tables_root,cfg.figures_root,cfg.reports_root,cfg.logs_root, ...
    cfg.checkpoint_root,cfg.failed_models_root,cfg.src_root,cfg.backup_root};
end
