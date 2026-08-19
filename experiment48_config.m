function cfg=experiment48_config(project_root)
%EXPERIMENT48_CONFIG Scale-tolerant waveform-invariant pair matcher.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment47_config(project_root); cfg.experiment_number=48;
cfg.models_root=fullfile(project_root,'models','experiment48');
cfg.results_root=fullfile(project_root,'results','experiment48');
cfg.tables_root=fullfile(cfg.results_root,'tables');
cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports');
cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints');
cfg.failed_models_root=fullfile(cfg.models_root,'failed_models');
cfg.src_root=fullfile(project_root,'src','experiment48');
cfg.backup_root=fullfile(project_root,'backups','before_experiment48');
cfg.scale_hypotheses=single([.94,.97,1,1.03,1.06]);
cfg.descriptor_bins=64; cfg.autocorrelation_lags=64;
cfg.training_seed=2048;
cfg.threshold_candidates=[.005;.01;.02;.05;.1;.2;.3;.4;.5;.6;.7;.8;.9];
cfg.model_names=["invariant_ridge";"invariant_mlp16";"invariant_mlp32"];
cfg.runtime_gate=2; cfg.freeze_macro_f1_margin=.005;
cfg.folders={cfg.models_root,cfg.tables_root,cfg.figures_root,cfg.reports_root, ...
    cfg.logs_root,cfg.checkpoint_root,cfg.failed_models_root,cfg.src_root, ...
    cfg.backup_root};
end
