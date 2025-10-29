# 快速开始指南

## ⚡ 30秒开始写作

### 第1步：编译
```bash
./compile.sh
```

### 第2步：修改信息
编辑 `main.tex` 第76-104行，填写：
- 论文标题
- 作者姓名
- 机构地址
- 摘要
- 关键词

### 第3步：开始写作
编辑各章节文件：
- `sec01_introduction.tex` - 引言
- `sec04_methodology.tex` - 方法
- `sec06_evaluation.tex` - 实验
- 其他章节...

---

## 📝 常用操作

### 添加图片
1. 放入 `figures/` 文件夹
2. 在文中使用：
```latex
\begin{figure}[ht]
\centering
\includegraphics[width=0.6\textwidth]{figures/image.png}
\caption{说明}
\label{fig:example}
\end{figure}
```

### 添加表格
```latex
\begin{table}[ht]
\centering
\caption{标题}
\begin{tabular}{|l|c|r|}
\hline
左 & 中 & 右 \\
\hline
A & B & C \\
\hline
\end{tabular}
\end{table}
```

### 添加参考文献
编辑 `references.bib`，然后用 `\citep{Key}` 引用

---

## 🧹 清理临时文件
```bash
./clean.sh
```

---

**详细文档请查看 README.md**

