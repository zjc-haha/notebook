# 个人学习笔记库（JupyterLab + 多语言内核 + GitHub）

基于 Miniconda 与 JupyterLab 搭建的多语言分类学习笔记仓库，支持在同一个 JupyterLab 界面中编写 **Python / C++ / C / JavaScript** 笔记并一键备份到 GitHub。

## 目录分类

- [`python/`](./python/) — Python 学习笔记与代码练习（内核：`Python (py-learn)`）
- [`cpp/`](./cpp/) — C++ 学习笔记与交互式代码（内核：`C++20`）
- [`c/`](./c/) — C 语言学习笔记与标准编译练习（内核：`C (gcc)`）
- [`javascript/`](./javascript/) — JavaScript / TypeScript 学习笔记（内核：`JavaScript / TypeScript (Deno)`）
- [`git/`](./git/) — Git 核心概念与实战练习（内核：`Bash`，内置 `/tmp/git_practice` 安全沙盒）
- [`linux/`](./linux/) — Linux 常用命令与系统基础知识（内核：`Bash`，命令实操内置 `/tmp/linux_practice` 安全沙盒）
- [`windows/`](./windows/) — Windows 系统使用、常用命令与学习笔记
- [`english/`](./english/) — 英语常用搭配、语法与句型笔记（建议使用 `.md` 格式记录）
- [`algorithms/`](./algorithms/) — 算法与数据结构（预留）
- [`assets/`](./assets/) — 笔记图片与素材（在 Notebook 中用 `../assets/图片名.png` 引用）
- [`scripts/`](./scripts/) — 一键启动与备份脚本

> 需要新增分类（如 `linux/`、`sql/`、`ml/`）时，直接在根目录新建文件夹即可。

## 已配置的语言内核

| 语言 | Launcher 内核名 | 所属 Conda 环境 | 说明 |
| :--- | :--- | :--- | :--- |
| Python | `Python (py-learn)` | `py-learn` | Python 3.12 + NumPy / Pandas / Matplotlib |
| C++ | `C++20` | `cpp-kernel` | `xeus-cpp`（LLVM/Clang 交互式执行，免写 `main`） |
| C | `C (gcc)` | `py-learn` | `jupyter-c-kernel`（调用系统 `gcc` 编译运行，支持 `//%cflags:`） |
| JavaScript / TS | `JavaScript / TypeScript (Deno)` | `js-kernel` | Deno 官方内置内核，原生支持 JS / TS 与顶层 `await` |
| Bash / Git / Linux | `Bash` | `py-learn` | `bash_kernel`（直接运行 Git / Shell 命令，单元格间保持工作目录） |

## 日常使用（终端快捷命令）

新开终端（或执行一次 `source ~/.bashrc`）后即可使用：

- **启动 JupyterLab**：
  ```bash
  nb
  ```
- **一键提交并备份到 GitHub**：
  ```bash
  nbsave "python: 新增笔记说明"
  # 不传说明时自动按当前时间生成提交信息：
  nbsave
  ```
- **网页端可视化备份**：在 JupyterLab 左侧 **Git 面板**中完成 Stage → Commit → 点顶部向上云朵图标 Push。

## 环境复现

```bash
# 主环境（Python + JupyterLab + C 内核）
conda env create -f environment.yml

# C++ 与 JavaScript 独立内核环境
conda create -n cpp-kernel -y xeus-cpp
conda create -n js-kernel -y deno
```
