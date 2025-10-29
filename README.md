# CAS LaTeX 空白模板

这是一个干净的 Elsevier CAS 双栏格式论文模板，已删除所有示例内容，可直接开始写作。

---

## 🚀 快速开始

### 1. 编译文档

```bash
./compile.sh
```

或手动编译：
```bash
pdflatex main.tex
bibtex main
pdflatex main.tex
pdflatex main.tex
```

### 2. 编辑内容

#### 修改论文信息
编辑 `main.tex` 第76-104行：
- 标题
- 作者信息
- 机构地址
- 摘要
- 关键词

#### 编辑章节内容
```
sec01_introduction.tex     - 引言
sec02_background.tex       - 背景知识
sec03_related_work.tex     - 相关工作
sec04_methodology.tex      - 方法/设计
sec05_implementation.tex   - 实现
sec06_evaluation.tex       - 实验评估
sec07_discussion.tex       - 讨论
sec08_conclusion.tex       - 结论
```

### 3. 添加参考文献

编辑 `references.bib`：
```bibtex
@article{YourKey2024,
  author  = {作者姓名},
  title   = {文章标题},
  journal = {期刊名称},
  year    = {2024},
  volume  = {卷号},
  pages   = {页码}
}
```

在文中引用：
```latex
\citep{YourKey2024}
```

### 4. 添加图片

1. 将图片放入 `figures/` 文件夹
2. 在文中引用：

```latex
\begin{figure}[ht]
\centering
\includegraphics[width=0.6\textwidth]{figures/your_image.png}
\caption{图片说明}
\label{fig:example}
\end{figure}
```

---

## 📂 文件结构

```
cas-template-empty/
├── main.tex                    # 主文件（编译入口）
├── references.bib              # 参考文献库
├── sec01_introduction.tex      # 第1章：引言
├── sec02_background.tex        # 第2章：背景
├── sec03_related_work.tex      # 第3章：相关工作
├── sec04_methodology.tex       # 第4章：方法
├── sec05_implementation.tex    # 第5章：实现
├── sec06_evaluation.tex        # 第6章：评估
├── sec07_discussion.tex        # 第7章：讨论
├── sec08_conclusion.tex        # 第8章：结论
├── figures/                    # 图片文件夹
├── cas-dc.cls                  # 双栏文档类
├── cas-sc.cls                  # 单栏文档类（备用）
├── cas-common.sty              # 通用样式
├── cas-model2-names.bst        # 参考文献格式
├── compile.sh                  # 编译脚本
└── clean.sh                    # 清理脚本
```

---

## 📝 LaTeX 常用语法

### 章节标题
```latex
\section{标题}
\subsection{子标题}
\subsubsection{三级标题}
```

### 列表
```latex
% 无序列表
\begin{itemize}
\item 第一项
\item 第二项
\end{itemize}

% 有序列表
\begin{enumerate}
\item 第一项
\item 第二项
\end{enumerate}
```

### 公式
```latex
% 行内公式
$E = mc^2$

% 独立公式
\begin{equation}
\label{eq:example}
f(x) = \int_0^{\infty} e^{-x^2} dx
\end{equation}
```

### 表格
```latex
\begin{table}[ht]
\centering
\caption{表格标题}
\label{tab:example}
\begin{tabular}{|l|c|r|}
\hline
左对齐 & 居中 & 右对齐 \\
\hline
数据1 & 数据2 & 数据3 \\
\hline
\end{tabular}
\end{table}
```

### 算法
```latex
\begin{algorithm}[h]
\caption{算法标题}
\label{alg:example}
\KwIn{输入参数}
\KwOut{输出结果}

步骤1\;
步骤2\;
\Return 结果\;

\end{algorithm}
```

### 代码
```latex
\begin{lstlisting}[language=Python]
def hello_world():
    print("Hello, World!")
\end{lstlisting}
```

### 交叉引用
```latex
% 创建标签
\label{sec:intro}      % 章节
\label{fig:example}    % 图片
\label{tab:results}    % 表格
\label{eq:formula}     % 公式

% 引用
如图 \ref{fig:example} 所示
详见第 \ref{sec:intro} 节
根据公式 \ref{eq:formula}
```

---

## 🔧 工具脚本

### 编译脚本
```bash
./compile.sh
# 自动执行完整编译流程
```

### 清理脚本
```bash
./clean.sh
# 删除所有临时文件
```

---

## 💡 写作建议

### 论文结构
1. **引言 (Introduction)**：背景、动机、贡献
2. **背景 (Background)**：基础概念和技术
3. **相关工作 (Related Work)**：现有研究综述
4. **方法 (Methodology)**：核心方法和算法
5. **实现 (Implementation)**：系统实现细节
6. **评估 (Evaluation)**：实验设置和结果
7. **讨论 (Discussion)**：意义、局限性、未来工作
8. **结论 (Conclusion)**：总结和展望

### 写作顺序建议
1. 先写方法和实验部分
2. 再写相关工作
3. 然后写引言和结论
4. 最后写摘要

### 图表建议
- 每个图表都要有标题和标签
- 在正文中引用所有图表
- 表格标题在上方，图片标题在下方
- 使用矢量图（PDF）以获得最佳质量

---

## ⚠️ 注意事项

1. **首次编译**需要运行4次命令（见快速开始）
2. **修改参考文献**后需要重新运行完整编译
3. **不要修改** `.cls` 和 `.sty` 文件
4. **文件名不要包含**空格和特殊字符
5. **中文支持**：在导言区添加 `\usepackage{ctex}`

---

## 🔄 切换单栏/双栏

修改 `main.tex` 第7行：

```latex
% 双栏（当前）
\documentclass[a4paper,fleqn]{cas-dc}

% 单栏
\documentclass[a4paper,fleqn]{cas-sc}
```

---

## 📚 更多资源

- [LaTeX 官方文档](https://www.latex-project.org/)
- [Overleaf LaTeX 教程](https://www.overleaf.com/learn)
- [Elsevier LaTeX 指南](https://www.elsevier.com/authors/policies-and-guidelines/latex-instructions)

---

## ✅ 检查清单

提交前请确认：

- [ ] 所有章节都已编写
- [ ] 所有图表都有标题和引用
- [ ] 参考文献格式正确
- [ ] 没有编译错误或警告
- [ ] PDF 可以正常打开
- [ ] 作者信息和机构地址正确
- [ ] 摘要和关键词已填写

---

**现在就开始写作吧！** 📝✨

