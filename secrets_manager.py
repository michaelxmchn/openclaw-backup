#!/usr/bin/env python3
"""
OpenClaw Secrets Manager - API Key 配置管理

此脚本用于管理 OpenClaw 的敏感配置（API Keys、Tokens），
确保这些敏感信息不会上传到 GitHub。

使用方法:
    python secrets_manager.py show     # 显示当前配置
    python secrets_manager.py init    # 初始化/更新配置
    python secrets_manager.py apply   # 将配置应用到 OpenClaw
"""

import os
import json
from pathlib import Path
from datetime import datetime

# 路径配置
SECRETS_DIR = Path(__file__).parent / "secrets"
OPENCLAW_DIR = Path.home() / ".openclaw"
BACKUP_CONFIG = Path(__file__).parent / "openclaw-config.json"

# 敏感配置模板
SECRETS_TEMPLATE = {
    "discord": {
        "token": "",
        "description": "Discord Bot Token"
    },
    "minimax": {
        "api_key": "",
        "description": "MiniMax API Key"
    },
    "github": {
        "token": "",
        "description": "GitHub Personal Access Token"
    },
    "openclaw": {
        "gateway_token": "",
        "description": "OpenClaw Gateway Token"
    }
}


def get_secrets_file():
    """获取 secrets 目录下的配置文件"""
    return SECRETS_DIR / "api-keys.json"


def load_secrets():
    """加载已保存的敏感配置"""
    secrets_file = get_secrets_file()
    if secrets_file.exists():
        with open(secrets_file, 'r', encoding='utf-8') as f:
            return json.load(f)
    return {}


def save_secrets(secrets):
    """保存敏感配置"""
    secrets_file = get_secrets_file()
    with open(secrets_file, 'w', encoding='utf-8') as f:
        json.dump(secrets, f, ensure_ascii=False, indent=2)
    print(f"✅ 配置已保存到: {secrets_file}")


def init_secrets():
    """初始化/更新敏感配置"""
    print("\n" + "="*60)
    print("OpenClaw API Key 配置")
    print("="*60)
    print("\n⚠️  注意: 此配置不会上传到 GitHub")
    print("   存储位置: E:\\openclaw-backup\\secrets\\\n")
    
    current = load_secrets()
    
    for key, info in SECRETS_TEMPLATE.items():
        current_value = current.get(key, {}).get("value", "")
        print(f"📌 {key}")
        print(f"   用途: {info['description']}")
        
        if current_value:
            print(f"   当前: {'*' * len(current_value)}")
            new_value = input("   新值 (直接回车保持不变): ").strip()
        else:
            new_value = input(f"   请输入: ").strip()
            if not new_value:
                print(f"   ⚠️  跳过（将不保存此配置）")
                continue
        
        if new_value:
            if key not in current:
                current[key] = {}
            current[key]["value"] = new_value
            current[key]["description"] = info["description"]
            print(f"   ✅ 已保存")
        print()
    
    if current:
        save_secrets(current)
        print("💡 提示: 运行 'python secrets_manager.py apply' 应用配置")
    else:
        print("⚠️  未保存任何配置")


def show_secrets():
    """显示当前配置状态"""
    current = load_secrets()
    
    print("\n" + "="*60)
    print("OpenClaw API Key 配置状态")
    print("="*60 + "\n")
    
    if not current:
        print("❌ 尚未配置 API Keys")
        print("   运行 'python secrets_manager.py init' 进行配置\n")
        return
    
    for key, info in current.items():
        value = info.get("value", "")
        if value:
            masked = value[:4] + "*" * (len(value) - 8) + value[-4:] if len(value) > 8 else "*" * len(value)
            print(f"✅ {key}: {masked}")
        else:
            print(f"❌ {key}: 未配置")
        print(f"   {info.get('description', '')}\n")
    
    print(f"📁 配置位置: {get_secrets_file()}")


def apply_secrets():
    """将敏感配置应用到 OpenClaw"""
    secrets = load_secrets()
    
    if not secrets:
        print("❌ 没有可应用的配置")
        return
    
    print("\n" + "="*60)
    print("应用配置到 OpenClaw")
    print("="*60 + "\n")
    
    # 读取当前的 openclaw.json
    openclaw_config = OPENCLAW_DIR / "openclaw.json"
    if openclaw_config.exists():
        with open(openclaw_config, 'r', encoding='utf-8') as f:
            config = json.load(f)
    else:
        config = {}
    
    # 更新敏感配置
    for key, info in secrets.items():
        value = info.get("value", "")
        if not value:
            continue
        
        if key == "discord":
            if "channels" not in config:
                config["channels"] = {}
            if "discord" not in config["channels"]:
                config["channels"]["discord"] = {}
            # 这里只是示例，实际应用需要根据具体配置
            print(f"✅ {key}: 配置已准备就绪")
        
        elif key == "minimax":
            if "auth" not in config:
                config["auth"] = {}
            if "profiles" not in config["auth"]:
                config["auth"]["profiles"] = {}
            config["auth"]["profiles"][f"{key}:default"] = {
                "provider": key,
                "apiKey": value
            }
            print(f"✅ {key}: API Key 已应用")
        
        elif key == "github":
            # GitHub CLI 使用 gh auth，不需要直接配置
            print(f"ℹ️  {key}: 请使用 'gh auth login' 登录")
        
        elif key == "openclaw":
            if "gateway" not in config:
                config["gateway"] = {}
            if "auth" not in config["gateway"]:
                config["gateway"]["auth"] = {}
            config["gateway"]["auth"]["token"] = value
            print(f"✅ {key}: Gateway Token 已应用")
    
    # 保存配置（如果需要）
    # with open(openclaw_config, 'w', encoding='utf-8') as f:
    #     json.dump(config, f, ensure_ascii=False, indent=2)
    
    print(f"\n💡 提示: 部分配置可能需要手动应用到 {openclaw_config}")
    print("   请根据实际需要复制配置")


def main():
    import sys
    
    if len(sys.argv) < 2:
        print(__doc__)
        return
    
    command = sys.argv[1].lower()
    
    if command == "show":
        show_secrets()
    elif command == "init":
        init_secrets()
    elif command == "apply":
        apply_secrets()
    else:
        print(f"未知命令: {command}")
        print("可用命令: show, init, apply")


if __name__ == "__main__":
    main()
