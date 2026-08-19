function cfg=experiment78_config(project_root)
%EXPERIMENT78_CONFIG Recall-safety merge on Experiment 76 frozen router.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment76_config(project_root); cfg.experiment_number=78;
cfg.models_root=fullfile(project_root,'models','experiment78'); cfg.results_root=fullfile(project_root,'results','experiment78');
cfg.tables_root=fullfile(cfg.results_root,'tables'); cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints'); cfg.src_root=fullfile(project_root,'src','experiment78');
cfg.deploy_function="experiment78_deploy_stream"; cfg.recall_merge_iou=.50;
cfg.recall_merge_min_confidence=.10;
cfg.recall_merge_min_windows=0;
cfg.folders={cfg.models_root,cfg.tables_root,cfg.logs_root,cfg.checkpoint_root,cfg.src_root};
end
