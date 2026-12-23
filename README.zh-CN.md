<p align="center">
  <img src="./icon.svg" alt="Python" width="64" height="64">
</p>

<h1 align="center">NoctNode Python</h1>

<p align="center">在 CPU 实例上使用 Python 3.11、3.12 或 3.13 清洗数据、运行自动化脚本和批处理任务。</p>

| 镜像版本 | Python | 基础系统 | 说明 |
| --- | --- | --- | --- |
| `3.12-ubuntu24.04-r3` | Python 3.12 | Ubuntu 24.04 · x86-64 · CPU | 推荐默认版本 |
| `3.13-debian12-r1` | Python 3.13 | Debian 12 · x86-64 · CPU | 新版本特性 |
| `3.11-debian12-r1` | Python 3.11 | Debian 12 · x86-64 · CPU | 兼容旧版依赖生态 |

全部版本均内置 `python`、`python3`、`pip`、`venv`、`sudo`，以及 Git、`curl`、`wget`、SSH 客户端、Vim、nano、`tmux`、`less`、`jq`、`htop`、`file`、`unzip`、`procps`、`iproute2` 和 DNS 工具（`dig`）。不含 C/C++ 编译器或 GPU 工具链，数据集与项目依赖需自行准备。

创建实例时选择 **CPU** 套餐，在「预装环境与应用」中选择 **Python**，并按上表挑选所需版本。实例运行后，打开网页终端或通过 SSH 登录。

## 创建虚拟环境，处理一批数据

系统 Python 保留 `externally-managed-environment` 保护，建议在数据盘项目目录内创建独立虚拟环境。以下示例使用标准库离线运行。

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

应看到所选版本的 `Python 3.x.y`、`mean_latency_ms=21` 和 `summary.txt` 的完整路径。运行自己的项目时，在 `/home/work` 下的项目目录中创建 `.venv`，再执行 `python -m pip install -r requirements.txt`。

## 常见问题

**`pip` 提示 `externally-managed-environment`**

先激活 `.venv`，再用 `python -m pip`。运行 `python -c 'import sys; print(sys.executable)'`，确认当前解释器路径包含 `.venv`。

**重新登录后找不到已安装的包**

回到项目目录，在新终端执行 `source .venv/bin/activate`。只要实例还在，`/home/work` 下的虚拟环境和 pip 缓存都可以继续复用。

> 请将文件保存在 `/home/work`，销毁实例前先备份到实例外。关闭终端后，运行中的实例仍会计费。
