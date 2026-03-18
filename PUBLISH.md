# 发布指南

## 1. 创建 GitHub 仓库

1. 访问 https://github.com/new
2. 仓库名称: `clean-claude-sessions`
3. 设置为 Public（公开）
4. 不要勾选 "Add a README file"（我们已经有了）
5. 点击 "Create repository"

## 2. 推送代码

```bash
# 进入项目目录
cd ~/.claude/projects/clean-claude-sessions

# 初始化 git
git init

# 添加所有文件
git add .

# 提交
git commit -m "Initial commit: Clean Claude Sessions skill"

# 关联远程仓库（替换 YOUR_USERNAME 为你的 GitHub 用户名）
git remote add origin https://github.com/YOUR_USERNAME/clean-claude-sessions.git

# 推送
git push -u origin main
```

## 3. 验证安装

发布后，你可以测试安装命令：

```bash
# 方式1：通过 claude-command 安装（如果 Claude Code 支持）
/claude-command install github.com/YOUR_USERNAME/clean-claude-sessions

# 方式2：手动克隆安装
git clone https://github.com/YOUR_USERNAME/clean-claude-sessions.git ~/.claude/commands/clean-claude-sessions
```

## 4. 分享

发布后可以分享到：
- **X/Twitter**: "发布了一个 Claude Code Skill，帮你清理无用的对话历史 🧹"
- **Claude Code Discord/社区**: 在相关频道分享
- **朋友**: 直接发送 GitHub 链接

安装命令：
```
git clone https://github.com/YOUR_USERNAME/clean-claude-sessions.git ~/.claude/commands/clean-claude-sessions
```

## 文件结构

```
clean-claude-sessions/
├── README.md                           # 项目说明
├── LICENSE                             # MIT 许可证
├── .gitignore                          # Git 忽略文件
├── PUBLISH.md                          # 本发布指南
└── commands/                           # 命令目录
    ├── sessions.md                     # /sessions 命令
    ├── clean-sessions.md               # /clean-sessions 命令
    └── clean-sessions-dry-run.md       # /clean-sessions-dry-run 命令
```

## 注意事项

1. **替换占位符**: 记得把 README.md 和 LICENSE 中的 `YOUR_USERNAME` 替换为你的实际用户名
2. **测试**: 发布前先在本地测试所有命令是否正常工作
3. **版本**: 可以使用 git tag 发布版本，如 `git tag v1.0.0`
