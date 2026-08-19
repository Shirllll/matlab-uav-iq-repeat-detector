function cfg=experiment61_config(project_root)
%EXPERIMENT61_CONFIG Strict nested controller for union proposals.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment60_config(project_root); cfg.experiment_number=61;
cfg.models_root=fullfile(project_root,'models','experiment61'); cfg.results_root=fullfile(project_root,'results','experiment61');
cfg.tables_root=fullfile(cfg.results_root,'tables'); cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports'); cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints'); cfg.failed_models_root=fullfile(cfg.models_root,'failed_models');
cfg.src_root=fullfile(project_root,'src','experiment61'); cfg.backup_root=fullfile(project_root,'backups','before_experiment61');
cfg.controller_probability_gates=[.05;.08;.10;.12;.14;.15;.16;.18;.20;.22;.24;.25;.26;.28;.30;.35;.40;.50];
cfg.controller_betas=[2;3;4;6;8]; cfg.controller_gate_offsets=[-1;0;1]; cfg.controller_include_bag=false;
cfg.nested_interval_leaf=5; cfg.nested_positive_weight=1; cfg.use_union_nms=true;
cfg.folders={cfg.models_root,cfg.tables_root,cfg.figures_root,cfg.reports_root,cfg.logs_root, ...
    cfg.checkpoint_root,cfg.failed_models_root,cfg.src_root,cfg.backup_root};
end
