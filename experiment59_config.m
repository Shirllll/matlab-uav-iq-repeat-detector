function cfg=experiment59_config(project_root)
%EXPERIMENT59_CONFIG Fine-grid high-recall nested controller.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment58_config(project_root); cfg.experiment_number=59;
cfg.models_root=fullfile(project_root,'models','experiment59'); cfg.results_root=fullfile(project_root,'results','experiment59');
cfg.tables_root=fullfile(cfg.results_root,'tables'); cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports'); cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints'); cfg.failed_models_root=fullfile(cfg.models_root,'failed_models');
cfg.src_root=fullfile(project_root,'src','experiment59'); cfg.backup_root=fullfile(project_root,'backups','before_experiment59');
cfg.controller_probability_gates=[.01;.02;.03;.04;.05;.06;.07;.08;.09;(.10:.01:.30)';.35;.40;.50];
cfg.controller_betas=[4;6;8;12;20]; cfg.controller_gate_offsets=[-2;-1;0]; cfg.controller_include_bag=false;
cfg.folders={cfg.models_root,cfg.tables_root,cfg.figures_root,cfg.reports_root,cfg.logs_root, ...
    cfg.checkpoint_root,cfg.failed_models_root,cfg.src_root,cfg.backup_root};
end
