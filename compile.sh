#!/bin/bash
# LaTeX 编译脚本
# 自动完成完整的编译流程

echo "================================================"
echo "  CAS-DC LaTeX 模板编译脚本"
echo "================================================"
echo ""

MAIN_FILE="main"

echo "[1/4] 第一次 pdflatex 编译..."
pdflatex -interaction=nonstopmode ${MAIN_FILE}.tex > /dev/null 2>&1
if [ $? -eq 0 ]; then
    echo "✓ 第一次编译完成"
else
    echo "✗ 第一次编译出现错误，请查看日志文件"
    exit 1
fi

echo "[2/4] 处理参考文献 (bibtex)..."
bibtex ${MAIN_FILE} > /dev/null 2>&1
if [ $? -eq 0 ]; then
    echo "✓ BibTeX 处理完成"
else
    echo "⚠ BibTeX 处理有警告（可能是正常的）"
fi

echo "[3/4] 第二次 pdflatex 编译..."
pdflatex -interaction=nonstopmode ${MAIN_FILE}.tex > /dev/null 2>&1
if [ $? -eq 0 ]; then
    echo "✓ 第二次编译完成"
else
    echo "✗ 第二次编译出现错误"
    exit 1
fi

echo "[4/4] 第三次 pdflatex 编译（解决交叉引用）..."
pdflatex -interaction=nonstopmode ${MAIN_FILE}.tex > /dev/null 2>&1
if [ $? -eq 0 ]; then
    echo "✓ 第三次编译完成"
else
    echo "✗ 第三次编译出现错误"
    exit 1
fi

echo ""
echo "================================================"
echo "  ✓ 编译成功！"
echo "  PDF 文件：${MAIN_FILE}.pdf"
echo "================================================"
echo ""

# 显示文件信息
if [ -f "${MAIN_FILE}.pdf" ]; then
    FILE_SIZE=$(du -h "${MAIN_FILE}.pdf" | cut -f1)
    echo "文件大小：${FILE_SIZE}"
    echo ""
fi

