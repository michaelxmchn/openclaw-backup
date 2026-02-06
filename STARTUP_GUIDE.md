# 🚀 OpenClaw 开机自动启动设置

本目录包含 OpenClaw 和 File Converter 的开机自动启动配置。

## 📁 文件说明

| 文件 | 功能 |
|------|------|
| `start-services.bat` | 启动所有服务 |
| `stop-services.bat` | 停止所有服务 |
| `setup-startup.bat` | 设置开机自动启动 |
| `remove-startup.bat` | 移除开机自动启动 |

## ⚡ 快速设置

### 方法 1: 一键设置（推荐）

双击运行：
```
E:\openclaw-backup\setup-startup.bat
```

这会自动创建开机启动快捷方式。

### 方法 2: 手动设置

1. 按 `Win + R`
2. 输入 `shell:startup`
3. 将 `E:\openclaw-backup\start-services.bat` 的快捷方式复制到打开的文件夹

## 🚦 服务管理

### 启动所有服务
```bash
E:\openclaw-backup\start-services.bat
```

### 停止所有服务
```bash
E:\openclaw-backup\stop-services.bat
```

### 移除开机启动
```bash
E:\openclaw-backup\remove-startup.bat
```

## 📊 启动的服务

| 服务 | 端口 | 用途 |
|------|------|------|
| OpenClaw Gateway | 18789 | AI 助手核心服务 |
| File Converter | 8000 | 文件转换 Web 服务 |

## 🌐 访问地址

- **File Converter**: http://localhost:8000
- **OpenClaw**: 通过配置的渠道（Discord 等）

## 📝 日志文件

- **OpenClaw 日志**: `E:\openclaw-backup\logs\openclaw.log`
- **Converter 日志**: `E:\file-converter\logs\service.log`

## 🔧 故障排除

### 服务无法启动
```bash
# 检查 WSL 状态
wsl --version

# 检查 OpenClaw 是否安装
openclaw --version
```

### 端口被占用
```bash
# 查看端口占用
netstat -ano | findstr 8000
netstat -ano | findstr 18789

# 结束占用进程
taskkill /PID <进程ID> /F
```

### 重启服务
```bash
# 停止
E:\openclaw-backup\stop-services.bat

# 启动
E:\openclaw-backup\start-services.bat
```

## 💡 提示

1. **首次使用**：确保 WSL 和 OpenClaw 已正确安装
2. **API Keys**：确保已在 `E:\openclaw-backup\secrets\` 配置
3. **网络要求**：确保电脑联网以访问 AI 服务
4. **电源设置**：确保电脑睡眠/关机设置允许网络唤醒（如需要远程访问）

## 🔒 安全注意

- 服务在本机运行，不暴露到公网
- 如需公网访问，需配置端口转发或 VPN
- 定期检查日志文件，及时发现问题

## 📞 联系

如有问题，请查看日志或联系管理员。
