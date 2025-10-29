#!/bin/bash
# LaTeX 临时文件清理脚本
# 删除编译过程中产生的所有临时文件

echo "================================================"
echo "  清理 LaTeX 临时文件"
echo "================================================"
echo ""

# 定义要删除的临时文件扩展名
TEMP_EXTENSIONS=(
    "*.aux"
    "*.log"
    "*.out"
    "*.bbl"
    "*.blg"
    "*.toc"
    "*.lof"
    "*.lot"
    "*.synctex.gz"
    "*.fls"
    "*.fdb_latexmk"
    "*.abs"
    "*.list"
    "*.nav"
    "*.snm"
    "*.vrb"
)

# 统计要删除的文件
file_count=0
for ext in "${TEMP_EXTENSIONS[@]}"; do
    count=$(ls $ext 2>/dev/null | wc -l)
    file_count=$((file_count + count))
done

if [ $file_count -eq 0 ]; then
    echo "✓ 没有找到临时文件，目录已经很干净了！"
    echo ""
    exit 0
fi

echo "找到 $file_count 个临时文件"
echo ""

# 询问用户是否继续
read -p "是否删除这些文件？(y/N): " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]; then
    # 删除临时文件
    for ext in "${TEMP_EXTENSIONS[@]}"; do
        rm -f $ext 2>/dev/null
    done
    
    echo ""
    echo "✓ 清理完成！"
    echo ""
else
    echo ""
    echo "✗ 取消清理操作"
    echo ""
    exit 0
fi

# 显示当前目录中的主要文件
echo "保留的源文件："
echo "----------------------------------------"
ls -lh *.tex *.bib *.bst *.cls *.sty *.png 2>/dev/null | grep -v "^d" | awk '{print $9, "(" $5 ")"}'
echo ""

