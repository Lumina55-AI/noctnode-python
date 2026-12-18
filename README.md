<p align="center">
  <img src="./icon.svg" alt="Python" width="64" height="64">
</p>

<h1 align="center">NoctNode Python</h1>

<p align="center">Clean datasets, automate tasks, and run batch jobs with Python 3.12 on a CPU instance.</p>

| Environment | Details |
| --- | --- |
| Version | `3.12-ubuntu24.04-r2` |
| Platform | Ubuntu 24.04 · x86-64 · CPU |
| Interpreter | Python 3.12 · `python` and `python3` |
| Included | pip, venv, sudo, and CA certificates |

Choose a **CPU** plan. Under **Preinstalled environment**, select **Python** and check the version shown above. Once the instance is running, open the web terminal or connect over SSH.

## Create an environment and process a batch

This example creates a fresh directory on the data disk and computes the mean of three request times with the standard library. It runs without downloading packages.

```bash
work=$(mktemp -d /home/work/python-demo.XXXXXX)
cd "$work"
python -m venv .venv
source .venv/bin/activate
python --version
python - <<'PY'
from pathlib import Path
from statistics import mean

samples_ms = [18, 21, 24]
summary = f"mean_latency_ms={mean(samples_ms)}"
Path("summary.txt").write_text(summary + "\n")
print(summary)
print(Path("summary.txt").resolve())
PY
```

Expect `Python 3.12.x`, followed by `mean_latency_ms=21` and the full path to `summary.txt`. To work on your own project, create the environment in its directory and run `python -m pip install -r requirements.txt` if the project supplies that file.

## Troubleshooting

**`pip` reports `externally-managed-environment`**

Activate `.venv` and use `python -m pip`. Check that `python -c 'import sys; print(sys.executable)'` points inside the environment.

**Imports fail after reconnecting**

Return to your project directory and run `source .venv/bin/activate` in the new shell. The environment stays on disk while the instance exists.

> Save your work in `/home/work` and back it up outside the instance before destroying it. Closing the terminal leaves the instance running and billable.
