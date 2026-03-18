# /clean-sessions

清理所有"空"会话（< 5KB 的 .jsonl 文件）

## 工具

**bash**

## 提示

扫描并删除 ~/.claude/projects 下的所有空会话文件。

**⚠️ 警告：此操作会永久删除文件，请先运行 /clean-sessions-dry-run 预览！**

执行流程：
1. 列出所有将要删除的文件（< 5KB）
2. 询问用户确认
3. 确认后执行删除
4. 显示清理结果

执行脚本：

```bash
projects_dir="$HOME/.claude/projects"
cd "$projects_dir" 2>/dev/null || { echo "❌ 项目目录不存在: $projects_dir"; exit 1; }

echo "🔍 扫描空会话文件..."
echo ""

files_to_delete=$(find . -name "*.jsonl" -size -5120c -type f 2>/dev/null)

if [ -z "$files_to_delete" ]; then
    echo "✅ 没有找到空会话文件，无需清理"
    exit 0
fi

# 统计信息
count=$(echo "$files_to_delete" | wc -l | tr -d ' ')
total_size=$(echo "$files_to_delete" | xargs stat -f%z 2>/dev/null | awk '{sum+=$1} END {print sum}')
total_size_kb=$(echo "scale=2; $total_size/1024" | bc 2>/dev/null || echo "$((total_size / 1024))")

echo "📋 将要删除以下文件:"
echo "$files_to_delete" | while read file; do
    size=$(stat -f%z "$file" 2>/dev/null || stat -c%s "$file" 2>/dev/null || echo "0")
    size_kb=$(echo "scale=2; $size/1024" | bc 2>/dev/null || echo "$((size / 1024))")
    echo "  🗑️  $file (${size_kb}KB)"
done

echo ""
echo "=================== ⚠️ 确认 ==================="
echo "文件数量: $count"
echo "占用空间: ${total_size_kb}KB"
echo ""
echo "⚠️ 这些文件将被永久删除，无法恢复！"
echo "💡 如果只是想预览，请运行 /clean-sessions-dry-run"
echo ""

# 需要用户确认
read -p "确认删除以上文件? (输入 'yes' 确认): " confirm

if [ "$confirm" != "yes" ]; then
    echo "❌ 已取消删除操作"
    exit 0
fi

echo ""
echo "🗑️ 正在删除文件..."

echo "$files_to_delete" | while read file; do
    rm -f "$file"
    echo "  ✅ 已删除: $file"
done

echo ""
echo "=================== ✅ 完成 ==================="
echo "已删除 $count 个空会话文件"
echo "释放了 ${total_size_kb}KB 空间"
echo ""
echo "💡 现在运行 /resume 时列表会更整洁"
```
