function cfg=experiment62_config(project_root)
%EXPERIMENT62_CONFIG Final high-recall union controller offset search.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment61_config(project_root); cfg.experiment_number=62;
cfg.models_root=fullfile(project_root,'models','experiment62'); cfg.results_root=fullfile(project_root,'results','experiment62');
cfg.tables_root=fullfile(cfg.results_root,'tables'); cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports'); cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints'); cfg.failed_models_root=fullfile(cfg.models_root,'failed_models');
cfg.src_root=fullfile(project_root,'src','experiment62'); cfg.backup_root=fullfile(project_root,'backups','before_experiment62');
cfg.controller_betas=[3;4;6;8]; cfg.controller_gate_offsets=[-3;-2;-1];
cfg.folders={cfg.models_root,cfg.tables_root,cfg.figures_root,cfg.reports_root,cfg.logs_root, ...
    cfg.checkpoint_root,cfg.failed_models_root,cfg.src_root,cfg.backup_root};
end
