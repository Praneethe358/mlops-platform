# Churn training pipeline

## Architecture and current behavior

src/train.py reads data/churn.csv, removes customerID, maps Churn and encodes features before fitting a random forest.

## Interfaces, data and deployment

Run training from the repository root in a disposable workspace. It writes models/model.pkl and can replace a prior model. There is no serving API in this training step.

## Troubleshooting

Check customerID and Churn columns and Yes or No labels before training. Keep a copy of the previous artifact and compare class metrics on the same split.

## Next validation

Persist preprocessing alongside the model and test inference on unseen categories before deploying.

## Local workflow

Run `make help` at the repository root for the available commands. Use `make doctor` to check prerequisites and `make check` for local validation. A source backup made with `make backup` includes committed Git history only. Keep separate copies of uncommitted files and private runtime data.
