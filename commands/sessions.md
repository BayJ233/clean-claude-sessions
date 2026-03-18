# /sessions

列出所有 Claude Code 项目及其会话统计

## 工具

**bash**

## 提示

列出 ~/.claude/projects 目录下的所有项目，显示每个项目的真实路径和会话数量。

执行步骤：
1. 进入 ~/.claude/projects 目录
2. 遍历所有子目录（项目）
3. 将目录名解码为真实路径（将 `-` 替换为 `/`）
4. 统计每个项目目录下的 .jsonl 文件数量
5. 按会话数量降序排列，输出表格

目录名解码规则：
- 目录名以 `-` 开头表示绝对路径
- 将 `-` 替换为 `/`
- 例如：`-Users-admin-Desktop-Project` → `/Users/admin/Desktop/Project`

执行脚本：

```bash
cd ~/.claude/projects 2>/dev/null || { echo "项目目录不存在"; exit 1; }

for dir in */; do
    [ -d "$dir" ] || continue
    dir="${dir%/}"
    decoded=$(echo "$dir" | sed 's/^-//' | sed 's/-/\//g')
    path="/$decoded"
    count=$(ls -1 "./$dir"/*.jsonl 2>/dev/null | wc -l | tr -d ' ')
    echo "${count}|${path}"
done | sort -t'|' -k1 -rn | awk -F'|' 'BEGIN {print "| 项目路径 | 会话数量 |"; print "|----------|----------|"} {printf "| %s | %s |\n", $2, $1}'
```
