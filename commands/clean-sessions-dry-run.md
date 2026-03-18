# /clean-sessions-dry-run

预览：扫描并列出所有"空"会话（不实际删除）

## 工具

**bash**

## 提示

扫描 ~/.claude/projects 下的所有 .jsonl 会话文件，找出"空"或"几乎空"的会话，**只显示不删除**。

判断标准：
- 文件大小 < 5KB（约 5000 字符）
- 这些文件通常只包含系统消息（登录、启动、file-history-snapshot 等）
- 没有用户的实际输入内容

执行后会显示：
- 每个项目路径
- 空会话数量
- 每个空会话的文件名、大小、行数、最后修改时间
- 总空会话数量和占用空间

执行脚本：

```bash
projects_dir="$HOME/.claude/projects"
cd "$projects_dir" 2>/dev/null || { echo "❌ 项目目录不存在: $projects_dir"; exit 1; }

empty_count=0
total_empty_size=0

for project_dir in */; do
    [ -d "$project_dir" ] || continue
    project_dir="${project_dir%/}"

    decoded=$(echo "$project_dir" | sed 's/^-//' | sed 's/-/\//g')
    path="/$decoded"

    project_empty=0
    project_empty_files=""

    for file in ./"$project_dir"/*.jsonl; do
        [ -f "$file" ] || continue

        filename=$(basename "$file")
        size=$(stat -f%z "$file" 2>/dev/null || stat -c%s "$file" 2>/dev/null || echo "0")

        # 判断是否为空会话（大小 < 5KB）
        if [ "$size" -lt 5120 ]; then
            lines=$(wc -l < "$file" | tr -d ' ')
            mtime=$(stat -f"%Sm" -t "%Y-%m-%d %H:%M" "$file" 2>/dev/null || stat -c "%y" "$file" 2>/dev/null | cut -d' ' -f1,2 | cut -d'.' -f1)
            size_kb=$(echo "scale=2; $size/1024" | bc 2>/dev/null || echo "$((size / 1024))")

            project_empty=$((project_empty + 1))
            project_empty_files="${project_empty_files}    📄 ${filename}\n      📊 大小: ${size_kb}KB | 行数: ${lines} | 修改: ${mtime}\n"
            empty_count=$((empty_count + 1))
            total_empty_size=$((total_empty_size + size))
        fi
    done

    if [ "$project_empty" -gt 0 ]; then
        echo ""
        echo "📁 项目: $path"
        echo "   空会话数量: $project_empty"
        echo "   空会话列表:"
        echo -e "$project_empty_files"
    fi
done

echo ""
echo "=================== 📊 汇总 ==================="
echo "总空会话数量: $empty_count"
total_empty_kb=$(echo "scale=2; $total_empty_size/1024" | bc 2>/dev/null || echo "$((total_empty_size / 1024))")
echo "总占用空间: ${total_empty_kb}KB"
echo ""
echo "💡 提示: 这是预览模式，没有实际删除任何文件"
echo "   确认要删除请运行: /clean-sessions"
```
