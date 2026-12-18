<p align="center">
  <img src="./icon.svg" alt="Python" width="64" height="64">
</p>

<h1 align="center">NoctNode Python</h1>

<p align="center">用 Python 3.12 在 CPU 实例上运行脚本和批处理任务。</p>

<p align="center">
  <a href="https://console.noctnode.com/instances/new?kind=cpu">创建实例</a> ·
  <a href="https://github.com/Lumina55-AI/noctnode-python/pkgs/container/noctnode-python">镜像包</a> ·
  <a href="https://docs.noctnode.com/guide/environments">配置指南</a> ·
  <a href="./README.md">English</a>
</p>

适合数据清洗、命令行工具和需要独立依赖环境的小型服务。如果要用 NVIDIA GPU 训练模型，可以选择 [NoctNode PyTorch](https://github.com/Lumina55-AI/noctnode-pytorch)。

| 环境 | 当前版本 |
| --- | --- |
| 运行平台 | Ubuntu 24.04 · x86-64 · CPU |
| 解释器 | Python 3.12，支持 `python` 和 `python3` |
| 内置工具 | pip、venv、sudo 和 CA 证书 |
| 项目依赖 | 建议用虚拟环境安装项目依赖。 |

```bash
docker pull ghcr.io/lumina55-ai/noctnode-python:3.12-ubuntu24.04-r2
```

## 在 NoctNode 上运行

1. 选择 **CPU** 套餐和区域，在 **预装环境与应用** 中选择 **Python**，核对上方的镜像版本。
2. 确认小时价和磁盘容量后创建实例。首次启动可能需要等待镜像下载。
3. 实例进入运行状态后，通过 [SSH 或网页终端](https://docs.noctnode.com/guide/ssh) 登录，执行下面的示例。

### 创建虚拟环境，处理一批数据

这个示例在数据盘上新建独立目录，用标准库计算三次请求的平均耗时。无需下载第三方包。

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

应看到 `Python 3.12.x`、`mean_latency_ms=21` 和 `summary.txt` 的完整路径。换成自己的项目时，在项目目录中创建虚拟环境。如果项目提供了依赖清单，再执行 `python -m pip install -r requirements.txt`。

> **保存成果**　将文件放在 `/home/work`，并在[销毁实例](https://docs.noctnode.com/guide/instances)前把需要保留的内容备份到实例外。关闭终端后，运行中的实例仍会计费。

## 在本地使用 Docker

下面的命令会输出 Python 版本后退出。

```bash
docker run --rm --platform linux/amd64 \
  ghcr.io/lumina55-ai/noctnode-python:3.12-ubuntu24.04-r2 \
  python -c 'import sys, venv; print(sys.version)'
```

要在本地项目中使用镜像，可以在项目目录执行下面的命令。当前目录会以可写方式挂载到 `/project`，写入该目录的文件会保留在本机。

```bash
docker run --rm -it --platform linux/amd64 \
  -v "$PWD:/project" -w /project \
  ghcr.io/lumina55-ai/noctnode-python:3.12-ubuntu24.04-r2 bash
```

## 常见问题

**`pip` 提示 `externally-managed-environment`**

先激活 `.venv`，再用 `python -m pip`。运行 `python -c 'import sys; print(sys.executable)'`，确认路径包含 `.venv`。

**重新登录后找不到已安装的包**

回到项目目录，在新终端执行 `source .venv/bin/activate`。只要实例还在，数据盘上的虚拟环境就可以继续使用。

## 构建与发布

在仓库根目录使用 [Dockerfile](./Dockerfile) 构建镜像，然后检查本地版本。

```bash
docker build --platform linux/amd64 -t noctnode-python:local .
docker run --rm --entrypoint python noctnode-python:local -c 'import sys, venv; assert sys.version_info[:2] == (3, 12)'
```

发布新版本时，在 [template.json](./template.json) 的 `versions` 数组首位添加新标签，同步更新 Dockerfile 和中英文说明。在 [Actions](https://github.com/Lumina55-AI/noctnode-python/actions/workflows/publish.yml) 中选择 `main` 分支运行 [Publish image](./.github/workflows/publish.yml)。工作流需要对应 GHCR 包的 **Write** 权限。已发布的标签不可覆盖。
