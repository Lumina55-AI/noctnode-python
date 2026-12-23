<p align="center">
  <img src="./icon.svg" alt="Python" width="64" height="64">
</p>

<h1 align="center">NoctNode Python</h1>

<p align="center">Clean datasets, automate tasks, and run batch jobs with Python 3.11, 3.12, or 3.13 on a CPU instance.</p>

| Version | Python | Base OS | Notes |
| --- | --- | --- | --- |
| `3.12-ubuntu24.04-r4` | Python 3.12 | Ubuntu 24.04 · x86-64 · CPU | Recommended default |
| `3.13-debian12-r2` | Python 3.13 | Debian 12 · x86-64 · CPU | Newer language features |
| `3.11-debian12-r2` | Python 3.11 | Debian 12 · x86-64 · CPU | Legacy package compatibility |

All versions provide `python`, `python3`, `pip`, `venv`, `sudo`, Git, `curl`, `wget`, SSH client, Vim, nano, `tmux`, `less`, `jq`, `htop`, `file`, `unzip`, `procps`, `iproute2`, and DNS utilities (`dig`). No C/C++ compiler or GPU toolkit is preinstalled. Bring your own datasets and project dependencies.

Choose a **CPU** plan. Under **Preinstalled environment**, select **Python** and pick the version you need from the table above. Once the instance is running, open the web terminal or connect over SSH.

## Create a virtual environment and process a batch

The system Python keeps its `externally-managed-environment` protection so project dependencies stay isolated on the data disk. This example runs offline using the standard library.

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

Expect your selected `Python 3.x.y`, followed by `mean_latency_ms=21` and the full path to `summary.txt`. For your own project, create `.venv` inside the project directory under `/home/work` and install dependencies with `python -m pip install -r requirements.txt`.

## Troubleshooting

**`pip` reports `externally-managed-environment`**

Activate `.venv` first, then run `python -m pip`. Verify with `python -c 'import sys; print(sys.executable)'` that the active interpreter is inside `.venv`.

**Imports fail after reconnecting**

Return to your project directory and run `source .venv/bin/activate` in the new terminal. Virtual environments and pip caches under `/home/work` stay on the data disk while the instance exists.

> Save your work in `/home/work` and back it up outside the instance before destroying it. Closing the terminal leaves the instance running and billable.
