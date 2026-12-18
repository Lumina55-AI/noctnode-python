# NoctNode Python

Python 3.12, pip, venv and sudo on Ubuntu 24.04. Use a virtual environment for project dependencies. The published image targets Linux on x86-64.

## Run

```sh
docker run --rm ghcr.io/lumina55-ai/noctnode-python:3.12-ubuntu24.04-r2 python --version
```

## Build locally

```sh
docker build --platform linux/amd64 -t noctnode-python:local .
```

## Publish

Publishing from this repository requires **Write** access for its GitHub Actions workflow on the matching GHCR package. You can build locally without this permission.

Prepend a version to `versions` in [template.json](template.json) with a new tag and its hardware requirements, update the example above and run **Publish image** from the Actions tab on `main`. The workflow checks the version before publishing. Existing versions are kept for reproducible deployments.
