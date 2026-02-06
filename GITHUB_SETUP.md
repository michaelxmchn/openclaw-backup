# OpenClaw Backup - GitHub 配置

## 首次设置

### 1. 确保已登录 GitHub CLI

```bash
gh auth status
```

如果未登录，运行：
```bash
gh auth login
```

### 2. 创建 GitHub 仓库

```bash
cd E:\openclaw-backup

# 创建公开仓库
gh repo create openclaw-backup --public --description "OpenClaw 配置备份仓库"

# 初始化并推送
git init
git add .
git commit -m "Initial commit: OpenClaw 配置备份"
git push -u origin master
```

## 日常使用

### 备份当前配置
```bash
# 方法 1: 使用一键脚本
E:\openclaw-backup\backup.bat

# 方法 2: 手动备份
cd E:\openclaw-backup
git add .
git commit -m "备份描述"
git push origin master
```

### 恢复配置
```bash
# 方法 1: 使用一键脚本
E:\openclaw-backup\restore.bat

# 方法 2: 手动恢复
cd E:\openclaw-backup
git fetch origin
git reset --hard origin/master
```

## GitHub 仓库地址

https://github.com/michaelxmchn/openclaw-backup

## 注意事项

1. **敏感文件不会上传** - 所有 API Keys 保存在 `secrets/` 目录
2. **确保 secrets 目录已配置** - 运行 `python secrets_manager.py init`
3. **定期备份** - 建议每周至少备份一次

## 问题排查

### 推送失败
```bash
# 检查认证状态
gh auth status

# 重新认证
gh auth login
```

### 恢复失败
```bash
# 检查网络
ping github.com

# 强制重置
git fetch --all
git reset --hard origin/master
```
