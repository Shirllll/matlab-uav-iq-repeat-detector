function cfg=experiment73_config(project_root)
%EXPERIMENT73_CONFIG Strict controller/router adaptation to selective scorer.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment62_config(project_root); cfg.experiment_number=73;
cfg.models_root=fullfile(project_root,'models','experiment73'); cfg.results_root=fullfile(project_root,'results','experiment73');
cfg.tables_root=fullfile(cfg.results_root,'tables'); cfg.figures_root=fullfile(cfg.results_root,'figures'); cfg.reports_root=fullfile(cfg.results_root,'reports');
cfg.logs_root=fullfile(cfg.results_root,'logs'); cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints'); cfg.failed_models_root=fullfile(cfg.models_root,'failed_models');
cfg.src_root=fullfile(project_root,'src','experiment73'); cfg.backup_root=fullfile(project_root,'backups','before_experiment73');
cfg.proposal_checkpoint_root=fullfile(project_root,'results','experiment55','checkpoints','train_proposals'); cfg.proposal_set_indices=1:numel(cfg.proposal_thresholds);
cfg.geometry_feature_path=fullfile(cfg.tables_root,'stream_geometry_features_train.csv'); cfg.router_probability_gates=[.10;.20;.30;.40;.50;.60;.70;.80;.90];
cfg.folders={cfg.models_root,cfg.tables_root,cfg.figures_root,cfg.reports_root,cfg.logs_root,cfg.checkpoint_root,cfg.failed_models_root,cfg.src_root,cfg.backup_root};
end
