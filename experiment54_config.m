function cfg=experiment54_config(project_root)
%EXPERIMENT54_CONFIG Observable edge-geometry stream controller.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment53_config(project_root); cfg.experiment_number=54;
cfg.models_root=fullfile(project_root,'models','experiment54'); cfg.results_root=fullfile(project_root,'results','experiment54');
cfg.tables_root=fullfile(cfg.results_root,'tables'); cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports'); cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints'); cfg.failed_models_root=fullfile(cfg.models_root,'failed_models');
cfg.src_root=fullfile(project_root,'src','experiment54'); cfg.backup_root=fullfile(project_root,'backups','before_experiment54');
cfg.geometry_anchor_levels=[.01,.02,.05,.10,.20,.30];
cfg.folders={cfg.models_root,cfg.tables_root,cfg.figures_root,cfg.reports_root,cfg.logs_root, ...
    cfg.checkpoint_root,cfg.failed_models_root,cfg.src_root,cfg.backup_root};
end
