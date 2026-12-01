<div align="center">
  <a href="https://github.com/jweihe/UCAS_Latex_Template">
    <img alt="UCAS Logo" src="figures/ucas_logo.png" width="420" />
  </a>

  <h1>国科大通用课程大作业模板</h1>
  <p><strong>LaTeX Template for UCAS Course Reports &amp; Term Papers</strong></p>

  <p>
    <a href="https://github.com/jweihe/UCAS_Latex_Template/actions/workflows/build.yml"><img alt="Build PDF" src="https://github.com/jweihe/UCAS_Latex_Template/actions/workflows/build.yml/badge.svg" /></a>
    <a href="https://www.overleaf.com/latex/templates/zhong-guo-ke-xue-yuan-da-xue-ke-cheng-lun-wen-mo-ban/nphpxhhqvnds"><img alt="Overleaf" src="https://img.shields.io/badge/Overleaf-在线使用-47A141?logo=overleaf&logoColor=white" /></a>
    <a href="LICENSE"><img alt="License: CC BY 4.0" src="https://img.shields.io/badge/License-CC%20BY%204.0-blue.svg" /></a>
    <img alt="XeLaTeX" src="https://img.shields.io/badge/Compiler-XeLaTeX-00468C" />
  </p>
</div>

---

## ✨ 模板特性

面向中国科学院大学（UCAS）研究生与本科生的**平时课程论文、文献调研报告、程序设计实验报告及期末结课大作业**，开箱即用、结构精简：

- **零侵入全局配置**：通过 `main.tex` 顶部的 `\ucassetup{...}` 一键设置标题、副标题、课程、姓名、学号、院所/班级、指导教师、页眉与行距，**无需手动修改 `.sty` 宏包源码**。
- **动态对齐封面**：选填字段（课程、专业/班级、指导教师/授课教师、副标题）按需开启，未填自动隐藏，标签与下划线严格垂直对齐。
- **完备中英文摘要与关键词**：内置中文 `abstract` + `\keywords{...}` 与英文 `enabstract` + `\enkeywords{...}` 环境（前置页采用罗马数字页码，正文从第 `1` 页开始编号）。
- **灵活行距调节**：支持在 `\ucassetup` 中通过 `linespread` 自由切换 `1.25`、`1.35`（默认，约合 20pt）或 `1.5` 倍行距。
- **学术排版组件齐全**：内置标准三线表（`booktabs`）、并排子图（`subcaption`）、中文定理证明环境（`\autoref` 自动区分“定理 / 引理 / 定义”）、支持中文注释的代码高亮（`listings`）、中文算法伪代码（`algorithm`）及圆角提示框（`\tbox`）。
- **国标参考文献**：默认优先启用符合国家标准 **GB/T 7714** 的数字顺序编码制（自动兼容新旧版 TeX Live 并回退 `unsrt`），同时支持行内平排引用 `\cite{}` 与上标引用 `\upcite{}`。

---

## 🖼️ 效果预览

| [封面页](figures/ucas_report.png) | [中英文摘要与关键词](figures/abstract.png) |
| :---: | :---: |
| ![封面效果图](figures/ucas_report.png) | ![摘要效果图](figures/abstract.png) |
| **[目录页](figures/index.png)** | **[子图 / 代码 / 算法 / 提示框](figures/body_demo.png)** |
| ![目录效果图](figures/index.png) | ![正文排版效果图](figures/body_demo.png) |

---

## 🚀 快速开始

### 方式一：Overleaf 在线编写（推荐）

模板已发布至 Overleaf 模板库，点击即可直接在线编辑（请确保左上角 **Menu → Compiler** 选择 **`XeLaTeX`**）：

👉 **[在 Overleaf 中打开国科大课程论文模板](https://www.overleaf.com/latex/templates/zhong-guo-ke-xue-yuan-da-xue-ke-cheng-lun-wen-mo-ban/nphpxhhqvnds)**

（也可点击本仓库右上角 **Code → Download ZIP** 或前往 [Releases](https://github.com/jweihe/UCAS_Latex_Template/releases) 下载最新压缩包，在 Overleaf 中选择 *New Project → Upload Project* 上传使用。）

### 方式二：本地编译（VS Code / 命令行）

项目已内置 `.latexmkrc` 与 `Makefile`，支持 MacTeX / TeX Live / TinyTeX：

```bash
# 克隆仓库
git clone https://github.com/jweihe/UCAS_Latex_Template.git
cd UCAS_Latex_Template

# 一键编译生成 main.pdf（自动调用 xelatex + bibtex）
latexmk
# 或使用 Make：
make pdf

# 清理编译中间文件
make clean
```

> 若使用 **VS Code + LaTeX Workshop** 插件，因 `main.tex` 首行已声明 `%!TeX program = xelatex` 且仓库根目录包含 `.latexmkrc`，直接保存即可自动触发 `XeLaTeX` 编译。

---

## ⚙️ 配置说明

打开 `main.tex`，在导言区的 `\ucassetup{...}` 中按需填写信息：

```latex
\ucassetup{
    title       = {XXXX课程报告},
    subtitle    = {XXXXXX进展调研与实验分析},     % 留空或注释则隐藏副标题
    % course    = {高级人工智能},                % 选填：封面显示“课程”
    % major     = {计算机科学与技术},            % 选填：显示“专业”（本科生可用 class = {XXXX班}）
    author      = {XXX},
    id          = {2026XXXXXXXXXXXX},
    institute   = {中国科学院计算技术研究所},
    % instructor= {XXX 教授},                    % 选填：显示“指导教师”（或用 teacher = {...} 显示“授课教师”）
    date        = {\today},                      % 设为空 {} 则不显示日期
    header      = {中国科学院大学课程报告},      % 省略则默认同 title；设为空 {} 则隐藏页眉
    linespread  = {1.35},                        % 行距倍数：可选 1.25 / 1.35 / 1.5
    colorlinks  = {true},                        % 打印黑白纸质版时可改为 false
}
```

### 目录结构

```text
UCAS_Latex_Template/
├── main.tex          # 主文档（全局配置、摘要、目录与正文编写）
├── UCASReport.sty    # 模板格式宏包（版面、封面、摘要、定理、代码与参考文献样式）
├── reference.bib     # BibTeX 参考文献数据库
├── figures/          # 图片资源文件夹（含矢量版校徽 ucas_logo.pdf）
├── .latexmkrc        # latexmk 自动使用 XeLaTeX 编译配置
└── Makefile          # 本地编译、清理与打包辅助脚本
```

---

## ❓ 常见问题（FAQ）

<details>
<summary><strong>1. 如何添加中文关键词和英文摘要？（Issue #1）</strong></summary>

模板已内置 `\keywords{...}` 命令以及英文摘要 `enabstract` + `\enkeywords{...}` 环境：

```latex
\begin{abstract}
这里是中文摘要正文……

\keywords{关键词1；关键词2；关键词3}
\end{abstract}

\begin{enabstract}
This is the English abstract...

\enkeywords{Keyword 1; Keyword 2; Keyword 3}
\end{enabstract}
```
</details>

<details>
<summary><strong>2. 默认行距是多少？如何调整为 1.5 倍或 1.25 倍行距？（Issue #2）</strong></summary>

- 原生 `ctexart`（`12pt` 小四号字）默认行距因子约为 `1.3`。本模板默认设置 `linespread = {1.35}`（对应行距约 `20pt`，版面疏密适中）。
- 如课程明确要求 **1.5 倍行距** 或 **1.25 倍行距**，直接在 `main.tex` 的 `\ucassetup` 中修改一行即可：
  ```latex
  \ucassetup{
      linespread = {1.5}, % 或 1.25
  }
  ```
- 如需对局部段落临时调距，也可直接使用 `setspace` 宏包提供的 `\begin{spacing}{1.5} ... \end{spacing}` 环境。
</details>

<details>
<summary><strong>3. 如何切换参考文献的行内引用 <code>[1]</code> 与上标引用 <code><sup>[1]</sup></code>？</strong></summary>

- **行内平排引用**：使用 `\cite{key}`，例如 `文献~\cite{vaswani2017attention} 提出了……`；
- **右上角上标引用**：使用 `\upcite{key}`，例如 `已有研究\upcite{vaswani2017attention}表明……`；
- 如需切换为 `unsrt` 或著者-出版年制，可在 `\ucassetup` 中设置 `bibstyle = {unsrt}`。
</details>

<details>
<summary><strong>4. 为什么编译报错提示找不到中文字体或编码错误？</strong></summary>

请确认编译器选择的是 **`XeLaTeX`**（而非 `pdfLaTeX`），且源文件保存为 `UTF-8` 编码。在最新 macOS 上若系统字体册尚未下载“楷体-简”或“仿宋”，可在字体验证/字体册（Font Book）中搜索下载，或在 `\documentclass[12pt,a4paper,UTF8,fontset=fandol]{ctexart}` 中指定开源 `fandol` 字库。
</details>

---

## 📚 致谢与参考

- [GBT7714-2015 标准下的 BibTeX 样式 (`gbt7714`)](https://github.com/zepinglee/gbt7714-bibtex-style)
- [中国科学院大学学位论文 LaTeX 模板 (`ucasthesis`)](https://github.com/mohuangrui/ucasthesis)
- [北京大学课程论文模板](https://www.overleaf.com/latex/templates/bei-jing-da-xue-ke-cheng-lun-wen-mo-ban/yntmqcktrzfh)

## 📄 开源协议

本项目采用 [Creative Commons Attribution 4.0 International (CC BY 4.0)](LICENSE) 协议开源。
