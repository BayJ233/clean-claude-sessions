# Clean Claude Sessions

清理 Claude Code 的空会话和无用对话历史，让你的 `/resume` 列表保持整洁。

## 问题背景

Claude Code 会在 `~/.claude/projects` 目录下为每个项目保存对话历史。但随着时间推移：
- 启动后没说话就退出的会话
- 登录失败的会话
- 测试用的短暂会话

这些都会积累下来，导致 `/resume` 列表越来越长，难以找到真正有价值的对话。

## 安装

### 一键安装（推荐）

```bash
curl -fsSL https://raw.githubusercontent.com/BayJ233/clean-claude-sessions/main/install.sh | bash
```

### 手动安装

```bash
git clone https://github.com/BayJ233/clean-claude-sessions.git ~/.claude/commands/clean-claude-sessions
```

### 更新

```bash
cd ~/.claude/commands/clean-claude-sessions && git pull
```

## 命令

### `/sessions`

列出所有项目及其会话统计：

```
| 项目路径 | 会话数量 |
|----------|----------|
| /Users/admin/project-a | 12 |
| /Users/admin/project-b | 3 |
```

### `/clean-sessions-dry-run`

**预览模式** - 扫描并显示会被清理的空会话，但不实际删除。

推荐先运行这个命令，确认无误后再执行真正的清理。

### `/clean-sessions`

**执行清理** - 删除所有空会话（< 5KB 的 `.jsonl` 文件）。

执行前会列出要删除的文件，需要确认后才真正删除。

## 什么是"空会话"？

通过大量实际数据分析，我们定义空会话的标准：

- **文件大小 < 5KB**（约 5000 字符）
- 通常只包含系统消息（登录、启动等）
- 没有用户的实际输入内容

## 安全说明

- ✅ 清理前会显示待删除文件列表
- ✅ 需要手动确认后才真正删除
- ✅ 只删除小文件（< 5KB），保留正常对话
- ✅ 当前正在进行的会话不会被影响

## License

MIT
