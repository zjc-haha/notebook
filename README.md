# 个人学习笔记库（Jupyter + GitHub）

基于 Miniconda（`py-learn`）与 JupyterLab 搭建的分类学习笔记仓库，支持在本地编写笔记、运行代码并一键备份到 GitHub。

## 目录分类

- [`python/`](./python/) — Python 学习笔记与代码练习（当前主攻）
- [`cpp/`](./cpp/) — C++ 学习笔记（预留）
- [`algorithms/`](./algorithms/) — 算法与数据结构（预留）
- [`assets/`](./assets/) — 笔记图片与素材（在 Notebook 中用 `../assets/图片名.png` 引用）
- [`scripts/`](./scripts/) — 一键启动与备份脚本

> 以后需要新增分类（如 `linux/`、`sql/`、`ml/`），直接在仓库根目录新建文件夹即可，JupyterLab 左侧文件栏会自动显示。

## 命名建议

- 按学习顺序编号：`01_python_basics.ipynb`、`02_data_structures.ipynb`
- 文件名尽量用英文、数字和下划线，避免空格

## 日常使用流程

### 1. 启动 JupyterLab

```bash
~/Projects/notebook/scripts/start.sh
```

或者手动启动：

```bash
cd ~/Projects/notebook
conda activate py-learn
jupyter lab
```

### 2. 写笔记与跑代码

在 JupyterLab 左侧点进对应分类目录（如 `python/`），点击 `+` 新建 Notebook（选择内核 `Python (py-learn)`）。

### 3. 备份到 GitHub

**方式 A：一键脚本（推荐）**

```bash
~/Projects/notebook/scripts/backup.sh "python: 新增列表与字典笔记"
```

不传提交说明时会自动生成带时间戳的说明：

```bash
~/Projects/notebook/scripts/backup.sh
```

**方式 B：JupyterLab 图形界面**

点击 JupyterLab 左侧边栏的 **Git 图标**，可直接查看修改、暂存（Stage）、提交（Commit）并推送（Push）。

## 首次绑定 GitHub（只需执行一次）

1. 配置 Git 用户信息（若尚未配置）：
   ```bash
   git config --global user.name "你的GitHub用户名"
   git config --global user.email "你的GitHub邮箱"
   ```
2. 在 GitHub 上新建一个空仓库（Public 或 Private 均可，不要勾选自动生成 README）。
3. 绑定远端并首次推送：
   ```bash
   cd ~/Projects/notebook
   git add .
   git commit -m "init: 初始化学习笔记仓库"
   git remote add origin <你的GitHub仓库地址>
   git push -u origin main
   ```

## 环境复现

```bash
conda env create -f environment.yml
```
