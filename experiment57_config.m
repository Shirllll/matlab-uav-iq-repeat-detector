function cfg=experiment57_config(project_root)
%EXPERIMENT57_CONFIG Nested stream-conditioned interval probability controller.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment56_config(project_root); cfg.experiment_number=57;
cfg.models_root=fullfile(project_root,'models','experiment57'); cfg.results_root=fullfile(project_root,'results','experiment57');
cfg.tables_root=fullfile(cfg.results_root,'tables'); cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports'); cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints'); cfg.failed_models_root=fullfile(cfg.models_root,'failed_models');
cfg.src_root=fullfile(project_root,'src','experiment57'); cfg.backup_root=fullfile(project_root,'backups','before_experiment57');
cfg.controller_probability_gates=[.01;.02;.03;.05;.08;.10;.12;.15;.18;.20;.22;.25;.30;.40;.50];
cfg.controller_betas=[1.5;2;2.5;3;4]; cfg.interval_learning_cycles=150;
cfg.controller_gate_offsets=0; cfg.controller_include_bag=true;
cfg.nested_interval_leaf=10; cfg.nested_positive_weight=2; cfg.use_union_nms=false;
cfg.folders={cfg.models_root,cfg.tables_root,cfg.figures_root,cfg.reports_root,cfg.logs_root, ...
    cfg.checkpoint_root,cfg.failed_models_root,cfg.src_root,cfg.backup_root};
end
