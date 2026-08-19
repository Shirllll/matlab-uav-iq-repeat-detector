function cfg=experiment52_config(project_root)
%EXPERIMENT52_CONFIG Recall-weighted train-only threshold controller.
if nargin<1 || isempty(project_root), project_root=fileparts(mfilename('fullpath')); end
cfg=experiment51_config(project_root); cfg.experiment_number=52;
cfg.models_root=fullfile(project_root,'models','experiment52');
cfg.results_root=fullfile(project_root,'results','experiment52');
cfg.tables_root=fullfile(cfg.results_root,'tables');
cfg.figures_root=fullfile(cfg.results_root,'figures');
cfg.reports_root=fullfile(cfg.results_root,'reports');
cfg.logs_root=fullfile(cfg.results_root,'logs');
cfg.checkpoint_root=fullfile(cfg.results_root,'checkpoints');
cfg.failed_models_root=fullfile(cfg.models_root,'failed_models');
cfg.src_root=fullfile(project_root,'src','experiment52');
cfg.backup_root=fullfile(project_root,'backups','before_experiment52');
cfg.recall_betas=[1;1.25;1.5;2;2.5];
cfg.controller_lambdas=[.1;1;10;100;1000];
cfg.fp_budget=8; cfg.runtime_gate=2; cfg.freeze_macro_f1_margin=.005;
cfg.folders={cfg.models_root,cfg.tables_root,cfg.figures_root,cfg.reports_root, ...
    cfg.logs_root,cfg.checkpoint_root,cfg.failed_models_root,cfg.src_root, ...
    cfg.backup_root};
end
