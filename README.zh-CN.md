<p align="center">
  <img src="./icon.svg" alt="Python" width="64" height="64">
</p>

<h1 align="center">NoctNode Python</h1>

<p align="center">在 CPU 实例上使用 Python 3.12 清洗数据、运行自动化脚本和批处理任务。</p>

| 环境 | 说明 |
| --- | --- |
| 镜像版本 | `3.12-ubuntu24.04-r2` |
| 运行平台 | Ubuntu 24.04 · x86-64 · CPU |
| 解释器 | Python 3.12，支持 `python` 和 `python3` |
| 内置工具 | pip、venv、sudo 和 CA 证书 |

创建实例时选择 **CPU** 套餐，在「预装环境与应用」中选择 **Python**，核对上表中的版本。实例运行后，打开网页终端或通过 SSH 登录。

## 创建虚拟环境，处理一批数据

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

## 常见问题

**`pip` 提示 `externally-managed-environment`**

先激活 `.venv`，再用 `python -m pip`。运行 `python -c 'import sys; print(sys.executable)'`，确认路径包含 `.venv`。

**重新登录后找不到已安装的包**

回到项目目录，在新终端执行 `source .venv/bin/activate`。只要实例还在，数据盘上的虚拟环境就可以继续使用。

> 请将文件保存在 `/home/work`，销毁实例前先备份到实例外。关闭终端后，运行中的实例仍会计费。
