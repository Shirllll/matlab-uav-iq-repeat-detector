function cfg=experiment46_config(project_root)
%EXPERIMENT46_CONFIG Multiscale token-pyramid alignment matcher.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment45_config(project_root); cfg.experiment_number=46;
cfg.models_root=fullfile(project_root,'models','experiment46');
cfg.results_root=fullfile(project_root,'results','experiment46');
cfg.tables_root=fullfile(cfg.results_root,'tables');
cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports');
cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints');
cfg.failed_models_root=fullfile(cfg.models_root,'failed_models');
cfg.src_root=fullfile(project_root,'src','experiment46');
cfg.backup_root=fullfile(project_root,'backups','before_experiment46');
cfg.projection_dimension=8; cfg.pyramid_levels=[2,4,8];
cfg.pyramid_shifts={[-1,0,1],[-1,0,1],[-2,-1,0,1,2]};
cfg.model_names=["pyramid_ridge";"pyramid_mlp16"; ...
    "pyramid_mlp16_no_base";"pyramid_mlp32"];
cfg.folders={cfg.models_root,cfg.tables_root,cfg.figures_root,cfg.reports_root, ...
    cfg.logs_root,cfg.checkpoint_root,cfg.failed_models_root,cfg.src_root, ...
    cfg.backup_root};
end
