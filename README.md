# 🔒 OpenClaw Backup

[![GitHub](https://img.shields.io/badge/GitHub-michaelxmchn%2Fopenclaw-backup-blue)](https://github.com/michaelxmchn/openclaw-backup)

OpenClaw 配置备份仓库 - 用于系统恢复和回滚

## ⚠️ 安全声明

**此仓库不包含任何 API Keys 或敏感信息！**

所有敏感配置（API Keys、Tokens、密码等）存储在本地，不会上传到 GitHub。

## 📁 备份内容

### 已备份
- ✅ `openclaw.json` - 主配置文件（不含敏感字段）
- ✅ `agents/` - 代理配置
- ✅ `canvas/` - 画布配置
- ✅ `completions/` - 自动补全配置
- ✅ `cron/` - 定时任务配置
- ✅ `devices/` - 设备配置
- ✅ `workspace/` - 工作空间配置（不含敏感文件）

### 不包含（本地存储）
- ❌ `credentials/` - API 凭据
- ❌ `identity/` - 身份认证文件
- ❌ `secrets/` - API Keys（本地的机密目录）

## 🔧 本地机密配置

API Keys 和敏感信息存储在：
```
E:\openclaw-backup\secrets\
```

### 管理命令

```bash
# 查看当前配置状态
python secrets_manager.py show

# 初始化/更新 API Keys
python secrets_manager.py init

# 应用配置到 OpenClaw
python secrets_manager.py apply
```

## 🚀 快速使用

### 一键备份（Windows）
```bash
E:\openclaw-backup\backup.bat
```

### 一键恢复（Windows）
```bash
E:\openclaw-backup\restore.bat
```

### 手动备份
```bash
cd E:\openclaw-backup
git add .
git commit -m "备份描述"
git push origin master
```

### 手动恢复
```bash
cd E:\openclaw-backup
git fetch origin
git reset --hard origin/master
```

## 📂 目录结构

```
openclaw-backup/
├── .gitignore           # Git 忽略规则（排除敏感文件）
├── backup.bat           # 一键备份脚本
├── restore.bat          # 一键恢复脚本
├── secrets/             # 本地机密配置（不上传 GitHub）
│   ├── api-keys.json    # API Keys（需手动配置）
│   └── secrets_manager.py  # 配置管理工具
├── openclaw-config/     # OpenClaw 配置备份
│   ├── openclaw.json
│   ├── agents/
│   ├── canvas/
│   ├── completions/
│   ├── cron/
│   ├── devices/
│   └── workspace/
├── README.md            # 本文档
└── GITHUB_SETUP.md       # GitHub 配置说明
```

## ⚡ 紧急恢复步骤

如果 OpenClaw 完全崩溃：

1. **重新安装 OpenClaw**
   ```bash
   npm install -g openclaw
   ```

2. **恢复配置**
   ```bash
   E:\openclaw-backup\restore.bat
   ```

3. **配置 API Keys**
   ```bash
   cd E:\openclaw-backup
   python secrets_manager.py init
   python secrets_manager.py apply
   ```

4. **重启 OpenClaw**
   ```bash
   openclaw gateway restart
   ```

## 🔒 安全建议

1. **永远不要**将 API Keys 上传到 GitHub
2. 定期运行 `backup.bat` 备份配置
3. 将 `secrets/` 目录加入系统备份
4. 使用强密码保护 GitHub 账户

## 📞 联系

- 项目维护：@michaelxmchn
- 紧急恢复：运行 `restore.bat`

## 📄 许可证

MIT License
