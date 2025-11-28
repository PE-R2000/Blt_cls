# Blt_cls

This repository vendors the Boltz model alongside helper scripts for running the
`--stop_after_pairformer` workflow used in our classifier experiments.

## Install

Create or activate the Python environment you intend to use, then install the
vendored package with pip:

```bash
pip install ./third_party/boltz
```

This installs the `boltz` CLI entrypoint (and all declared dependencies) so the
predictor can be invoked from anywhere on your PATH. If you already have the
required dependencies available, you can opt into an editable install instead:

```bash
pip install -e ./third_party/boltz
```

## Running predictions

Once the package is installed, you can launch a prediction run that stops after
the Pairformer stage and emits embeddings by calling the helper script:

```bash
./scripts/run_boltz_stop_after_pairformer.sh <batch_dir> <out_dir> [--seed N]
```

The script forwards all additional arguments to the `boltz predict` command, so
flags accepted by Boltz can be appended freely.
