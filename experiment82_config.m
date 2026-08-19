function cfg=experiment82_config(project_root)
%EXPERIMENT82_CONFIG Fast train-only surrogate of Experiment 76 router.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment81_config(project_root); cfg.experiment_number=82;
cfg.models_root=fullfile(project_root,'models','experiment82'); cfg.results_root=fullfile(project_root,'results','experiment82');
cfg.tables_root=fullfile(cfg.results_root,'tables'); cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints'); cfg.router_tree_leaf_candidates=[2;5;10;20];
cfg.folders={cfg.models_root,cfg.tables_root,cfg.logs_root,cfg.checkpoint_root};
end
