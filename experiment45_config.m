function cfg=experiment45_config(project_root)
%EXPERIMENT45_CONFIG Train-only natural-candidate hard-negative reranking.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment44_config(project_root); cfg.experiment_number=45;
cfg.models_root=fullfile(project_root,'models','experiment45');
cfg.results_root=fullfile(project_root,'results','experiment45');
cfg.tables_root=fullfile(cfg.results_root,'tables');
cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports');
cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints');
cfg.failed_models_root=fullfile(cfg.models_root,'failed_models');
cfg.src_root=fullfile(project_root,'src','experiment45');
cfg.backup_root=fullfile(project_root,'backups','before_experiment45');
cfg.mining_streams_per_suite=48; cfg.mining_seed=2045;
cfg.maximum_positive_per_stream=256;
cfg.maximum_negative_per_type=64; cfg.random_negative_per_stream=64;
cfg.threshold_candidates=(.3:.1:.9)'; cfg.runtime_gate=2;
cfg.reranker_names=["ridge_logistic";"interaction_logistic";"mlp16"];
cfg.folders={cfg.models_root,cfg.tables_root,cfg.figures_root,cfg.reports_root, ...
    cfg.logs_root,cfg.checkpoint_root,cfg.failed_models_root,cfg.src_root, ...
    cfg.backup_root};
end
