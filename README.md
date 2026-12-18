<p align="center">
  <img src="./icon.svg" alt="Python" width="64" height="64">
</p>

<h1 align="center">NoctNode Python</h1>

<p align="center">Run Python 3.12 scripts and batch jobs on a CPU instance.</p>

<p align="center">
  <a href="https://console.noctnode.com/instances/new?kind=cpu">Create instance</a> ·
  <a href="https://github.com/Lumina55-AI/noctnode-python/pkgs/container/noctnode-python">GHCR</a> ·
  <a href="https://docs.noctnode.com/en/guide/environments">Guide</a> ·
  <a href="./README.zh-CN.md">简体中文</a>
</p>

Choose this image for data cleanup, command-line tools, or a small service with its own dependencies. For training on an NVIDIA GPU, start with [NoctNode PyTorch](https://github.com/Lumina55-AI/noctnode-pytorch).

| Environment | Included in this release |
| --- | --- |
| Platform | Ubuntu 24.04 · x86-64 · CPU |
| Interpreter | Python 3.12 · `python` and `python3` |
| Included | pip, venv, sudo, and CA certificates |
| Dependencies | Create a virtual environment for your own packages. |

```bash
docker pull ghcr.io/lumina55-ai/noctnode-python:3.12-ubuntu24.04-r2
```

## Run on NoctNode

1. Choose a **CPU** plan and region. In **Preinstalled environment**, select **Python** and check the version against the tag above.
2. Review the hourly price and disk size before creating the instance. The first launch may take longer while the image downloads.
3. Once the instance is running, connect by [SSH or web terminal](https://docs.noctnode.com/en/guide/ssh) and run the example below.

### Create an environment and process a batch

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

> **Keep your work.** Save files under `/home/work` and copy anything you need off the instance before [destroying it](https://docs.noctnode.com/en/guide/instances). Closing your terminal leaves the instance running and billable.

## Run with Docker

This check prints the Python version and exits.

```bash
docker run --rm --platform linux/amd64 \
  ghcr.io/lumina55-ai/noctnode-python:3.12-ubuntu24.04-r2 \
  python -c 'import sys, venv; print(sys.version)'
```

To work with an existing project, run the command below from its directory. It mounts that directory at `/project` with write access, so files you create there remain on your computer.

```bash
docker run --rm -it --platform linux/amd64 \
  -v "$PWD:/project" -w /project \
  ghcr.io/lumina55-ai/noctnode-python:3.12-ubuntu24.04-r2 bash
```

## Troubleshooting

**`pip` reports `externally-managed-environment`**

Activate `.venv` and use `python -m pip`. Check that `python -c 'import sys; print(sys.executable)'` points inside the environment.

**Imports fail after reconnecting**

Return to your project directory and run `source .venv/bin/activate` in the new shell. The environment stays on disk while the instance exists.

## Build and publish

From the repository root, build the [Dockerfile](./Dockerfile) and check the local image.

```bash
docker build --platform linux/amd64 -t noctnode-python:local .
docker run --rm --entrypoint python noctnode-python:local -c 'import sys, venv; assert sys.version_info[:2] == (3, 12)'
```

To publish a release, add a new tag at the start of `versions` in [template.json](./template.json). Update the Dockerfile and both READMEs to match. Run [Publish image](./.github/workflows/publish.yml) from the [Actions tab](https://github.com/Lumina55-AI/noctnode-python/actions/workflows/publish.yml) on `main`. The workflow needs **Write** access to the matching GHCR package. Published tags stay immutable.
