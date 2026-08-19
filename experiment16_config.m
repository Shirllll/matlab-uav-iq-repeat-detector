function cfg=experiment16_config(project_root)
%EXPERIMENT16_CONFIG Fresh blind holdout and cheap deployment path.

if nargin<1 || isempty(project_root)
    project_root=fileparts(mfilename('fullpath'));
end
cfg=struct();
cfg.project_root=project_root;
cfg.random_seed=162026;
cfg.manifest_source=fullfile(project_root,'data','experiment13', ...
    'dataset_manifest.csv');
cfg.truth_source=fullfile(project_root,'labels','experiment13', ...
    'true_instances.csv');
cfg.data_root=fullfile(project_root,'data','experiment16');
cfg.raw_root=fullfile(cfg.data_root,'raw');
cfg.manifest_path=fullfile(cfg.data_root,'dataset_manifest.csv');
cfg.labels_root=fullfile(project_root,'labels','experiment16');
cfg.truth_path=fullfile(cfg.labels_root,'true_instances.csv');
cfg.augmentation_path=fullfile(cfg.labels_root, ...
    'strong_augmentation.csv');
cfg.models_root=fullfile(project_root,'models','experiment16');
cfg.results_root=fullfile(project_root,'results','experiment16');
cfg.tables_root=fullfile(cfg.results_root,'tables');
cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports');
cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints');
cfg.feature_root=fullfile(cfg.checkpoint_root,'fast_features_v2');
cfg.feature_cache_path=fullfile(cfg.data_root,'fast_candidate_cache_v2.mat');
cfg.window_length=512;
cfg.window_step=256;
cfg.remote_separation=2304;
cfg.top_k=5;
cfg.robust_epsilon=1e-8;
cfg.contamination_trim=0.01;
cfg.positive_overlap_threshold=0.50;
cfg.offset_tolerance=256;
cfg.iou_threshold=0.50;
cfg.calibration_train_range=[31,40];
cfg.calibration_tune_range=[41,50];
cfg.blind_range=[61,80];
cfg.standard_blind_range=[81,100];
cfg.score_thresholds=[0.50,0.70,0.80,0.90,0.93,0.95, ...
    0.97,0.98,0.99,0.995];
cfg.reciprocal_k_values=[Inf,3,5];
cfg.shift_tolerances=[128,256];
cfg.minimum_alignment_support=[1,2];
cfg.minimum_interval_windows=[1,2];
cfg.maximum_window_gap=512;
cfg.validation_recall_floor=0.92;
cfg.validation_worst_recall_floor=0.85;
cfg.standard_f1_target=0.94;
cfg.blind_f1_target=0.85;
cfg.blind_recall_target=0.90;
cfg.runtime_ratio_target=2.0;
cfg.strong=struct('cfo_range',[-1e-3,1e-3], ...
    'amplitude_range',[0.4,1.6],'snr_range',[-10,0], ...
    'tap_range',[8,12],'multipath_decay',0.35, ...
    'fading_amplitude_sigma',0.35,'fading_phase_sigma',0.35, ...
    'nonlinear_range',[0.35,0.70], ...
    'occlusion_range',[0.25,0.45]);
cfg.folders={cfg.data_root,cfg.raw_root,cfg.labels_root, ...
    cfg.models_root,cfg.tables_root,cfg.figures_root, ...
    cfg.reports_root,cfg.logs_root,cfg.checkpoint_root, ...
    cfg.feature_root};
end
