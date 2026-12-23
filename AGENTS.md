# Working on Churn training pipeline

Read [the maintenance guide](docs/PROJECT_STATUS.md) before editing.

Keep customer records private. Use a fresh .venv and never load an untrusted pickle. Do not stage changes in the tracked venv directory.

Run `make doctor` and `make check` before a PR. Record any skipped integration checks and update the guide when interfaces or setup change. Stage only the intended paths and exclude credentials and local runtime data.
