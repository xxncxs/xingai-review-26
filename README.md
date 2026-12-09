# 信概复习 26

《信息学科概论》（大一）期末复习资料，LaTeX 排版，十章覆盖全部考点。

主要依据《信息学概论重点整理》《25 信息学概论仅勾重点参考》《25 秋信概回忆版》三份速通群内文件、教材、每章教学 PPT，以及老师提供的《信息学科概论习题》整理而成。

## 内容

| 章 | 标题 |
|---|---|
| 1 | 信息科学与技术基础 |
| 2 | 计算机基础知识 |
| 3 | 计算机硬件系统 |
| 4 | 计算机软件 |
| 5 | 操作系统 |
| 6 | 数据库基本原理 |
| 7 | 通讯技术基础 |
| 8 | 计算机网络基础 |
| 9 | 自动化技术基础 |
| 10 | 信息安全基础 |

另附 [26秋信概回忆版.pdf](26秋信概回忆版.pdf)：2026 年秋季学期考试题目回忆，题目清单版。

## 已发布版本

| 文件 | 说明 |
|---|---|
| [1.0.0.pdf](1.0.0.pdf) | 正式版，十章完成，修正错别字，补全操作系统功能 |
| [0.1.0-beta.3.pdf](0.1.0-beta.3.pdf) | 测试版最后一版 |
| [0.1.0-beta.2.pdf](0.1.0-beta.2.pdf) | 测试版 |
| [0.1.0-beta.1.pdf](0.1.0-beta.1.pdf) | 测试版 |
| [0.1.0-alpha.4.pdf](0.1.0-alpha.4.pdf) | 预览版 |
| [0.1.0-alpha.3.pdf](0.1.0-alpha.3.pdf) | 预览版 |
| [0.1.0-alpha.2.pdf](0.1.0-alpha.2.pdf) | 预览版 |

版本号遵循语义化版本：`alpha` 阶段补充章节，`beta` 阶段校对与排版，`1.0.0` 为定稿。

## 构建

需要 TeX Live（XeLaTeX + biber + latexmk）。

```powershell
latexmk -xelatex elegantbook-cn.tex    # 生成 elegantbook-cn.pdf
clear.bat                              # 清理中间文件
```

编译产物 `elegantbook-cn.pdf` 不入库，需要发布的版本另存为纯版本号文件名后提交。

## 目录结构

```
elegantbook-cn.tex   主文件：封面信息、十章装配
chapters/            正文 chap1–chap10
figure/              正文插图
image/               封面与配图
elegantbook.cls      排版模板（ElegantBook 4.7）
reference.bib        参考文献
build.lua            ElegantBook 自带的 l3build 脚本
*.pdf                各版本的成品
```

## 许可

排版模板 [ElegantBook](https://github.com/ElegantLaTeX/ElegantBook) 遵循 LaTeX Project Public License 1.3c，见 [License](License)。正文内容仅供复习交流使用。
