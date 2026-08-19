function cfg=experiment56_config(project_root)
%EXPERIMENT56_CONFIG Edge-statistics and partner-consistency interval model.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment55_config(project_root); cfg.experiment_number=56;
cfg.models_root=fullfile(project_root,'models','experiment56'); cfg.results_root=fullfile(project_root,'results','experiment56');
cfg.tables_root=fullfile(cfg.results_root,'tables'); cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports'); cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints'); cfg.failed_models_root=fullfile(cfg.models_root,'failed_models');
cfg.src_root=fullfile(project_root,'src','experiment56'); cfg.backup_root=fullfile(project_root,'backups','before_experiment56');
cfg.proposal_threshold=.03; cfg.interval_probability_gates=[0;.001;.002;.005;.01;.02;.03;.05;.08;.10;.15;.20;.30;.40;.50;.60;.70;.80;.90];
cfg.interval_learning_cycles=150;
cfg.folders={cfg.models_root,cfg.tables_root,cfg.figures_root,cfg.reports_root,cfg.logs_root, ...
    cfg.checkpoint_root,cfg.failed_models_root,cfg.src_root,cfg.backup_root};
end
