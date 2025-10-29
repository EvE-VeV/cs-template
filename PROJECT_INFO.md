# 项目信息

## 📌 模板类型
**CAS LaTeX 空白模板** - Elsevier CAS (Common Article Style)

## 📊 项目统计

| 项目 | 数量/大小 |
|------|----------|
| 总文件数 | 20个 |
| 总大小 | 200KB |
| LaTeX源文件 | 10个 |
| 章节数 | 8个 |
| 样式文件 | 4个 |
| 文档文件 | 3个 |
| 工具脚本 | 2个 |

## 📂 完整文件清单

### LaTeX 源文件
1. `main.tex` (2.8KB) - 主文件
2. `sec01_introduction.tex` (165B) - 引言
3. `sec02_background.tex` (233B) - 背景
4. `sec03_related_work.tex` (237B) - 相关工作
5. `sec04_methodology.tex` (541B) - 方法
6. `sec05_implementation.tex` (295B) - 实现
7. `sec06_evaluation.tex` (866B) - 评估
8. `sec07_discussion.tex` (293B) - 讨论
9. `sec08_conclusion.tex` (113B) - 结论
10. `references.bib` (1.0KB) - 参考文献库

### 样式文件
1. `cas-dc.cls` (4.0KB) - 双栏文档类
2. `cas-sc.cls` (4.1KB) - 单栏文档类
3. `cas-common.sty` (75KB) - 通用样式
4. `cas-model2-names.bst` (31KB) - 引用格式

### 文档文件
1. `README.md` (5.6KB) - 完整使用指南
2. `QUICKSTART.md` (1.0KB) - 快速开始
3. `使用说明.txt` (2.3KB) - 中文简要说明

### 工具脚本
1. `compile.sh` (1.5KB) - 编译脚本
2. `clean.sh` (1.4KB) - 清理脚本

### 其他
1. `figures/` - 图片文件夹
2. `.gitignore` - Git 忽略文件

## ✨ 特点

- ✅ **干净空白** - 删除所有示例内容
- ✅ **模块化** - 8个独立章节文件
- ✅ **双版本** - 支持双栏和单栏
- ✅ **即用** - 一键编译
- ✅ **文档齐全** - 3层文档说明
- ✅ **最小化** - 仅200KB

## 🚀 使用流程

```
1. 编辑 main.tex（标题、作者、摘要）
2. 编辑 sec*.tex（各章节内容）
3. 编辑 references.bib（添加参考文献）
4. 添加图片到 figures/ 文件夹
5. 运行 ./compile.sh
6. 查看生成的 main.pdf
```

## 📋 模板特性

### 支持的功能
- [x] 双栏/单栏切换
- [x] 参考文献管理（BibTeX）
- [x] 图片插入
- [x] 表格创建
- [x] 算法排版
- [x] 代码高亮
- [x] 数学公式
- [x] 交叉引用
- [x] 多作者支持
- [x] 通讯作者标注

### 加载的宏包
- natbib - 参考文献管理
- graphicx - 图片处理
- algorithm2e - 算法排版
- listings - 代码高亮
- tikz - 绘图
- subcaption - 子图
- cleveref - 智能引用

## 🎯 适用场景

- ✓ 计算机科学论文
- ✓ 工程技术论文
- ✓ 数学论文
- ✓ Elsevier 旗下期刊投稿
- ✓ 学位论文
- ✓ 技术报告

## 📖 推荐写作顺序

1. Introduction
2. Background
3. Methodology
4. Implementation
5. Evaluation
6. Related Work
7. Discussion
8. Conclusion
9. Abstract (最后写)

## ⚡ 快速命令

```bash
# 编译
./compile.sh

# 清理
./clean.sh

# 只编译一次（快速预览）
pdflatex main.tex

# 查看PDF
open main.pdf              # macOS
xdg-open main.pdf          # Linux
start main.pdf             # Windows
```

## 📦 版本信息

- **模板版本**: CAS Bundle v2.1
- **文档类**: cas-dc / cas-sc
- **LaTeX要求**: LaTeX2e (1995/12/01 或更高)
- **创建日期**: 2024-10-23

---

**准备好开始写作了！** 🚀

