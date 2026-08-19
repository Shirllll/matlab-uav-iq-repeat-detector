function cfg=experiment41_config(project_root)
%EXPERIMENT41_CONFIG Pair-conditioned local neural matcher experiment.

if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment40_config(project_root); cfg.experiment_number=41;
cfg.data_root=fullfile(project_root,'data','experiment41');
cfg.labels_root=fullfile(project_root,'labels','experiment41');
cfg.models_root=fullfile(project_root,'models','experiment41');
cfg.results_root=fullfile(project_root,'results','experiment41');
cfg.tables_root=fullfile(cfg.results_root,'tables');
cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports');
cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints');
cfg.pair_index_checkpoint_root=fullfile(cfg.checkpoint_root,'pair_indices');
cfg.training_checkpoint_root=fullfile(cfg.checkpoint_root,'training');
cfg.failed_models_root=fullfile(cfg.models_root,'failed_models');
cfg.src_root=fullfile(project_root,'src','experiment41');
cfg.backup_root=fullfile(project_root,'backups','before_experiment41');
cfg.exp40_graph_model=fullfile(project_root,'models','experiment40', ...
    'selected_graph_proposal.mat');
cfg.exp40_pair_samples=fullfile(project_root,'results','experiment40', ...
    'checkpoints','expanded_pair_samples.mat');
cfg.exp40_summary=fullfile(project_root,'results','experiment40','tables', ...
    'experiment40_summary.csv');
cfg.window_length=512; cfg.window_channels=2; cfg.rng_seed=2026;
cfg.batch_size=64; cfg.maximum_epochs=40; cfg.learning_rate=1e-4;
cfg.weight_decay=1e-4; cfg.early_stopping_patience=6;
cfg.threshold_candidates=(0.3:0.1:0.9)';
cfg.model_names=["mlp16_statistics";"correlation_volume_only"; ...
    "statistics_only";"correlation_volume_statistics"; ...
    "tiny_cross_attention_statistics"];
cfg.normalization_names=["rank_quantile";"global_robust_mad"; ...
    "per_source_rank";"per_score_family_rank"];
cfg.folders={cfg.data_root,cfg.labels_root,cfg.models_root,cfg.tables_root, ...
    cfg.figures_root,cfg.reports_root,cfg.logs_root,cfg.checkpoint_root, ...
    cfg.pair_index_checkpoint_root,cfg.training_checkpoint_root, ...
    cfg.failed_models_root,cfg.src_root,cfg.backup_root};
end
