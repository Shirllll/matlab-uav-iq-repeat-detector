function cfg=experiment76_config(project_root)
%EXPERIMENT76_CONFIG Train-OOF maximum-recall feasible router candidate.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment73_config(project_root); cfg.experiment_number=76;
cfg.models_root=fullfile(project_root,'models','experiment76');
cfg.results_root=fullfile(project_root,'results','experiment76');
cfg.tables_root=fullfile(cfg.results_root,'tables'); cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints'); cfg.src_root=fullfile(project_root,'src','experiment76');
cfg.folders={cfg.models_root,cfg.tables_root,cfg.logs_root,cfg.checkpoint_root,cfg.src_root};
end
