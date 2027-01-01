# BAT-PLC-code

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25869114.svg)](https://doi.org/10.5281/zenodo.25869114)

Metabolomics figure code from a mouse immune-aging study. From LC-MS metabolomics (Ctrl vs PLC, three biological replicates per group) it produces a `pheatmap` heatmap of a curated compound panel and of the full compound table, a volcano plot of differentially expressed metabolites, and a nested donut chart of HMDB class counts.

## Pipeline layout

| File | Step |
|------|------|
| `src/04.metabolite.R` | Metabolomics figures: heatmaps, volcano plot, nested donut chart |

## Metabolomics figures (`04.metabolite.R`)

Figures from LC-MS metabolomics (Ctrl vs PLC, three replicates per group):

- Row-scaled `pheatmap` heatmaps: a curated 20-compound panel (TCA intermediates, amino acids, nucleotides, etc.) from `ori2.xlsx`, and the full compound table from `ori.xlsx`.
- Volcano plot from `Differentially Expressed Metabolites.xlsx` (sheet `Aged_CL`): up/down called at |log2FC| > 1 and P < 0.05, point size scaled by VIP.
- Nested donut chart: metabolite subclasses (inner ring) grouped into superclasses (outer ring) from the HMDB class counts.

## Input data (not included in this repo)

- Metabolomics tables: `ori.xlsx`, `ori2.xlsx`, `Differentially Expressed Metabolites.xlsx` (sheet `Aged_CL`).

## Environment

- R with: `ggplot2`, `openxlsx`, `RColorBrewer`, `scales`, `ggsci`, `data.table`, `tibble`, `stringr`, `dplyr`, `ggpubr`, `tidyverse`, `ggthemes`, `patchwork`, `readxl`, `pheatmap`, `formattable`.

## A note on paths

The script still carries absolute paths from the original working environment (data and output dirs). Edit the `setwd()` and `read.xlsx()` paths to match your data layout before running anything.

## Citation

This code is archived on Zenodo. To cite it:

> Liu, Hailiang (2027). Propionylcarnitine promotes hippocampal metabolic support and cognitive function through astrocytic PHGDH and PKM2 (v1.0.0). Zenodo. https://doi.org/10.5281/zenodo.25869114

A machine-readable form is available in [CITATION.cff](CITATION.cff).

## License

MIT License. See [LICENSE](LICENSE).

---

# 中文说明

# 小鼠免疫衰老代谢组学作图代码

一套针对小鼠免疫衰老研究的代谢组学作图代码。基于 LC-MS 代谢组学数据（Ctrl 对照 vs PLC，每组三个生物学重复），产出精选化合物面板热图与完整化合物表热图、差异代谢物火山图、以及按 HMDB 分类计数的双层环形图。

## 文件结构

| 文件 | 步骤 |
|------|------|
| `src/04.metabolite.R` | 代谢组学图：热图、火山图、双层环形图 |

## 代谢组学图（`04.metabolite.R`）

基于 LC-MS 代谢组学数据（Ctrl 对照 vs PLC，每组三个重复）作图：

- 行标准化的 `pheatmap` 热图：一张是 `ori2.xlsx` 里精选的 20 个化合物（TCA 中间产物、氨基酸、核苷酸等），一张是 `ori.xlsx` 的完整化合物表。
- 火山图，来自 `Differentially Expressed Metabolites.xlsx`（sheet `Aged_CL`）：|log2FC| > 1 且 P < 0.05 判为上调/下调，点大小按 VIP 缩放。
- 双层环形图：内环为代谢物小类、外环为大类，按 HMDB 分类计数。

## 输入数据（不在本仓库中）

- 代谢组学表：`ori.xlsx`、`ori2.xlsx`、`Differentially Expressed Metabolites.xlsx`（sheet `Aged_CL`）。

## 运行环境

- R，需要：`ggplot2`、`openxlsx`、`RColorBrewer`、`scales`、`ggsci`、`data.table`、`tibble`、`stringr`、`dplyr`、`ggpubr`、`tidyverse`、`ggthemes`、`patchwork`、`readxl`、`pheatmap`、`formattable`。

## 关于路径的说明

脚本里仍保留原始工作环境的绝对路径（数据目录、输出目录）。运行前请先把 `setwd()` 和 `read.xlsx()` 路径改成你自己的数据布局。

## 引用

本代码已存档于 Zenodo，引用方式：

> Liu, Hailiang (2027). Propionylcarnitine promotes hippocampal metabolic support and cognitive function through astrocytic PHGDH and PKM2 (v1.0.0). Zenodo. https://doi.org/10.5281/zenodo.25869114

机器可读格式见 [CITATION.cff](CITATION.cff)。

## 许可证

MIT 许可证，见 [LICENSE](LICENSE)。
