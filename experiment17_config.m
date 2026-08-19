function cfg=experiment17_config(project_root)
%EXPERIMENT17_CONFIG Frozen-model streaming integration experiment.

if nargin<1 || isempty(project_root)
    project_root=fileparts(mfilename('fullpath'));
end
cfg=experiment16_config(project_root);
cfg.experiment_number=17;
cfg.random_seed=172026;
cfg.source_manifest_path=fullfile(project_root,'data', ...
    'experiment13','dataset_manifest.csv');
cfg.source_truth_path=fullfile(project_root,'labels', ...
    'experiment13','true_instances.csv');
cfg.data_root=fullfile(project_root,'data','experiment17');
cfg.raw_root=fullfile(cfg.data_root,'raw');
cfg.manifest_path=fullfile(cfg.data_root,'stream_manifest.csv');
cfg.segment_path=fullfile(cfg.data_root,'stream_segments.csv');
cfg.labels_root=fullfile(project_root,'labels','experiment17');
cfg.truth_path=fullfile(cfg.labels_root,'true_instances.csv');
cfg.augmentation_path=fullfile(cfg.labels_root, ...
    'strong_augmentation.csv');
cfg.models_root=fullfile(project_root,'models','experiment17');
cfg.frozen_model_path=fullfile(project_root,'models', ...
    'experiment16','cheap_rerankers.mat');
cfg.results_root=fullfile(project_root,'results','experiment17');
cfg.tables_root=fullfile(cfg.results_root,'tables');
cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports');
cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints');
cfg.validation_range=[101,110];
cfg.boundary_audit_range=[111,120];
cfg.blind_range=[121,140];
cfg.domains=["standard","strong"];
cfg.chunk_size_candidates=[4096,8192,16384];
cfg.history_length_candidates=[16384,32768];
cfg.confirmation_chunks=1;
cfg.sample_rate_for_rtf=1e6;
cfg.validation_recall_floor=0.90;
cfg.validation_worst_domain_recall_floor=0.85;
cfg.blind_f1_target=0.85;
cfg.blind_recall_target=0.90;
cfg.streaming_offline_f1_gap_target=0.05;
cfg.folders={cfg.data_root,cfg.raw_root,cfg.labels_root, ...
    cfg.models_root,cfg.tables_root,cfg.figures_root, ...
    cfg.reports_root,cfg.logs_root,cfg.checkpoint_root};
end
