#!/bin/bash

# SF Pay SDK 一键部署脚本
# 自动完成Git仓库初始化、远程仓库设置、发布到GitHub Packages

set -e

echo "🚀 SF Pay SDK 一键部署脚本"
echo "================================"

# 配置信息
REPO_NAME="sfpaysdk-android"
GROUP_ID="com.sfpay"
ARTIFACT_ID="sfpaysdk"
VERSION="1.4.1"

# 检查当前目录
echo "📁 当前目录: $(pwd)"

# 检查AAR文件
AAR_FILE="sfpaysdk-android-V1.4.1-release.aar"
if [ ! -f "$AAR_FILE" ]; then
    echo "❌ 错误: 找不到AAR文件 $AAR_FILE"
    exit 1
fi

echo "✅ 找到AAR文件: $AAR_FILE"

# 初始化Git仓库（如果尚未初始化）
if [ ! -d ".git" ]; then
    echo "📦 初始化Git仓库..."
    git init
    git add .
    git commit -m "feat: 发布SF Pay SDK v$VERSION"
    echo "✅ Git仓库初始化完成"
else
    echo "✅ Git仓库已存在"
    git add .
    git commit -m "chore: 更新SF Pay SDK发布配置" || true
fi

# 获取GitHub用户名
echo ""
echo "🔐 请输入GitHub相关信息:"
read -p "📧 您的GitHub用户名: " GITHUB_USERNAME

if [ -z "$GITHUB_USERNAME" ]; then
    echo "❌ 错误: GitHub用户名不能为空"
    exit 1
fi

# 设置远程仓库
REMOTE_URL="https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
CURRENT_REMOTE=$(git remote get-url origin 2>/dev/null || echo "")

if [ -z "$CURRENT_REMOTE" ]; then
    echo "🌐 设置远程仓库: $REMOTE_URL"
    git remote add origin "$REMOTE_URL"
else
    echo "✅ 远程仓库已设置: $CURRENT_REMOTE"
fi

# 创建GitHub仓库（如果不存在）
echo ""
echo "🏗️ 检查GitHub仓库..."
if command -v gh >/dev/null 2>&1; then
    if gh repo view "$GITHUB_USERNAME/$REPO_NAME" >/dev/null 2>&1; then
        echo "✅ GitHub仓库已存在: $GITHUB_USERNAME/$REPO_NAME"
    else
        echo "📦 创建GitHub仓库..."
        gh repo create "$REPO_NAME" --public --description "SF Pay Android SDK" --confirm
        echo "✅ GitHub仓库创建成功"
    fi
else
    echo "⚠️ 未安装GitHub CLI，请手动创建仓库: https://github.com/new"
    echo "💡 仓库名称: $REPO_NAME"
    echo "💡 描述: SF Pay Android SDK"
    echo "💡 权限: Public"
    read -p "按回车键继续..."
fi

# 推送到GitHub
echo ""
echo "📤 推送到GitHub..."
git branch -M main
git push -u origin main

# 创建发布标签
echo ""
echo "🏷️ 创建发布标签 v$VERSION..."
git tag "v$VERSION"
git push origin "v$VERSION"

# 等待GitHub Actions运行
echo ""
echo "⏳ 等待GitHub Actions发布流程..."
echo "💡 发布过程通常需要2-5分钟"

# 显示发布状态链接
REPO_FULL_NAME="$GITHUB_USERNAME/$REPO_NAME"
echo ""
echo "✅ 部署完成!"
echo ""
echo "🔗 重要链接:"
echo "📊 Actions状态: https://github.com/$REPO_FULL_NAME/actions"
echo "📦 Packages页面: https://github.com/$REPO_FULL_NAME/packages"
echo "🏠 仓库主页: https://github.com/$REPO_FULL_NAME"

# 生成使用说明
echo ""
echo "📝 其他人使用方式:"
cat << EOF

// 1. 在项目的 build.gradle 中添加仓库配置
repositories {
    maven {
        url = uri("https://maven.pkg.github.com/$REPO_FULL_NAME")
        credentials {
            username = project.findProperty("gpr.user") ?: System.getenv("GITHUB_USERNAME")
            password = project.findProperty("gpr.key") ?: System.getenv("GITHUB_TOKEN")
        }
    }
}

// 2. 添加依赖
dependencies {
    implementation '$GROUP_ID:$ARTIFACT_ID:$VERSION'
}

// 3. 配置认证信息（可选，在 ~/.gradle/gradle.properties 中）
gpr.user=您的GitHub用户名
gpr.key=您的GitHub Personal Access Token

EOF

echo "🎉 恭喜! SF Pay SDK 已成功部署到GitHub Packages"
echo ""
echo "💡 其他人现在可以通过远程依赖使用您的SDK:"
echo "   implementation 'com.sfpay:sfpaysdk:1.4.1'"
echo ""
echo "================================"
echo "🚀 部署完成!"