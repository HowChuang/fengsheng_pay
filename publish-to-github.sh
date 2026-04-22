#!/bin/bash

# SF Pay SDK GitHub Packages发布脚本
# 一键发布到GitHub Packages，让其他人可以直接远程依赖

set -e

echo "=== isoftstone Pay SDK GitHub Packages发布脚本 ==="

# 配置信息
GROUP_ID="zhaoweichuang"
ARTIFACT_ID="isoftstone"
VERSION="1.4.1"
AAR_FILE="sfpaysdk-android-V1.4.1-release.aar"

# 检查AAR文件是否存在
if [ ! -f "$AAR_FILE" ]; then
    echo "❌ 错误: 找不到AAR文件 $AAR_FILE"
    exit 1
fi

echo "📦 AAR文件: $AAR_FILE"
echo "🏷️ Group ID: $GROUP_ID"
echo "📚 Artifact ID: $ARTIFACT_ID"
echo "🔖 Version: $VERSION"

# 检查Git仓库状态
if [ ! -d ".git" ]; then
    echo "❌ 错误: 当前目录不是Git仓库"
    echo "💡 请先初始化Git仓库: git init && git add . && git commit -m 'Initial commit'"
    exit 1
fi

echo ""
echo "📋 发布前检查:"

# 检查是否已设置远程仓库
REMOTE_URL=$(git remote get-url origin 2>/dev/null || echo "")
if [ -z "$REMOTE_URL" ]; then
    echo "❌ 错误: 未设置Git远程仓库"
    echo "💡 请先设置远程仓库: git remote add origin https://github.com/你的用户名/你的仓库名.git"
    exit 1
fi

echo "✅ 远程仓库: $REMOTE_URL"

# 检查是否已登录GitHub CLI
if command -v gh >/dev/null 2>&1; then
    if gh auth status >/dev/null 2>&1; then
        echo "✅ GitHub CLI已登录"
    else
        echo "⚠️ 警告: GitHub CLI未登录，请运行: gh auth login"
    fi
else
    echo "⚠️ 警告: 未安装GitHub CLI，请安装: brew install gh"
fi

echo ""
echo "🚀 开始发布到GitHub Packages..."

# 创建发布标签
TAG="v$VERSION"
if git rev-parse "$TAG" >/dev/null 2>&1; then
    echo "⚠️ 标签 $TAG 已存在，跳过创建"
else
    echo "🏷️ 创建发布标签: $TAG"
    git tag "$TAG"
fi

# 推送到远程仓库
echo "📤 推送到远程仓库..."
git push origin main
git push origin "$TAG"

echo ""
echo "✅ 发布流程已启动!"
echo ""
echo "📊 接下来会发生:"
echo "1. GitHub Actions会自动运行发布工作流"
echo "2. SDK会被发布到GitHub Packages"
echo "3. 其他人可以通过以下方式依赖:"
echo ""
echo "📝 依赖配置:"
cat << EOF

// 在项目的 build.gradle 中添加:
repositories {
    maven {
        url = uri("https://maven.pkg.github.com/$(echo $REMOTE_URL | sed 's|.*github.com/||' | sed 's|\.git$||')")
        credentials {
            username = project.findProperty("gpr.user") ?: System.getenv("GITHUB_USERNAME")
            password = project.findProperty("gpr.key") ?: System.getenv("GITHUB_TOKEN")
        }
    }
}

dependencies {
    implementation '$GROUP_ID:$ARTIFACT_ID:$VERSION'
}

EOF

echo ""
echo "🔗 发布完成后，其他人可以:"
echo "1. 在他们的项目中添加上述依赖配置"
echo "2. 配置GitHub认证信息"
echo "3. 直接使用 implementation '$GROUP_ID:$ARTIFACT_ID:$VERSION'"
echo ""
echo "📱 无需手动导入libs目录，实现真正的远程依赖!"
echo ""
echo "=== 发布流程完成 ==="
echo "💡 查看发布状态: https://github.com/$(echo $REMOTE_URL | sed 's|.*github.com/||' | sed 's|\.git$||')/actions"
echo "💡 查看包信息: https://github.com/$(echo $REMOTE_URL | sed 's|.*github.com/||' | sed 's|\.git$||')/packages"