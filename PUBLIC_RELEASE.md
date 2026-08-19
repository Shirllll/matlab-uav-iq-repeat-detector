# Public release inventory

Included:

- Frozen Experiment 82 inference source and dependency chain.
- Four fitted model artifacts required by the public inference entry point.
- Aggregate tune, independent-blind, runtime, and smoke-test results.

Explicitly excluded:

- Raw or generated I/Q streams.
- Training, tune, or blind labels.
- Per-stream blind inference outputs and checkpoint hashes.
- Failed-experiment caches, backups, MATLAB preferences, and temporary files.
- Absolute workstation paths and account credentials.

The two earlier failed blind evaluations were not used to fit or select the
published model. Experiment 83 was generated only after the Experiment 82
candidate and protocol had been frozen.
