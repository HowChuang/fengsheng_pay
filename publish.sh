#!/bin/bash

# SF Pay SDK Maven发布脚本
# 支持手动创建Maven仓库结构，无需Gradle环境

set -e

echo "=== SF Pay SDK Maven发布脚本 ==="

# 配置信息
GROUP_ID="zhaoweichuang"
ARTIFACT_ID="isoftstone"
VERSION="1.4.1"
AAR_FILE="sfpaysdk-android-V1.4.1-release.aar"

# 检查AAR文件是否存在
if [ ! -f "$AAR_FILE" ]; then
    echo "错误: 找不到AAR文件 $AAR_FILE"
    exit 1
fi

echo "AAR文件: $AAR_FILE"
echo "Group ID: $GROUP_ID"
echo "Artifact ID: $ARTIFACT_ID"
echo "Version: $VERSION"

# 创建本地Maven仓库目录结构
LOCAL_REPO="local-maven-repo"
MAVEN_PATH="$LOCAL_REPO/$(echo $GROUP_ID | tr '.' '/')/$ARTIFACT_ID/$VERSION"

echo ""
echo "创建Maven仓库结构..."
mkdir -p "$MAVEN_PATH"

# 复制AAR文件到Maven仓库
cp "$AAR_FILE" "$MAVEN_PATH/$ARTIFACT_ID-$VERSION.aar"

# 生成POM文件
cat > "$MAVEN_PATH/$ARTIFACT_ID-$VERSION.pom" << EOF
<?xml version="1.0" encoding="UTF-8"?>
<project xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 https://maven.apache.org/xsd/maven-4.0.0.xsd" xmlns="http://maven.apache.org/POM/4.0.0" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
  <modelVersion>4.0.0</modelVersion>
  <groupId>$GROUP_ID</groupId>
  <artifactId>$ARTIFACT_ID</artifactId>
  <version>$VERSION</version>
  <packaging>aar</packaging>
  <name>isoftstone Pay SDK</name>
  <description>isoftstone Pay Android SDK</description>
  <url>https://github.com/HowChuang/fengsheng_pay</url>
  <licenses>
    <license>
      <name>The Apache License, Version 2.0</name>
      <url>http://www.apache.org/licenses/LICENSE-2.0.txt</url>
    </license>
  </licenses>
  <developers>
    <developer>
      <id>HowChuang</id>
      <name>HowChuang</name>
      <email>dev@example.com</email>
    </developer>
  </developers>
  <scm>
    <connection>scm:git:github.com/HowChuang/fengsheng_pay.git</connection>
    <developerConnection>scm:git:ssh://github.com/HowChuang/fengsheng_pay.git</developerConnection>
    <url>https://github.com/HowChuang/fengsheng_pay</url>
  </scm>
</project>
EOF

# 生成校验文件（兼容macOS和Linux）
cd "$MAVEN_PATH"
if command -v sha1sum >/dev/null 2>&1; then
    sha1sum "$ARTIFACT_ID-$VERSION.aar" | cut -d' ' -f1 > "$ARTIFACT_ID-$VERSION.aar.sha1"
    sha1sum "$ARTIFACT_ID-$VERSION.pom" | cut -d' ' -f1 > "$ARTIFACT_ID-$VERSION.pom.sha1"
    md5sum "$ARTIFACT_ID-$VERSION.aar" | cut -d' ' -f1 > "$ARTIFACT_ID-$VERSION.aar.md5"
    md5sum "$ARTIFACT_ID-$VERSION.pom" | cut -d' ' -f1 > "$ARTIFACT_ID-$VERSION.pom.md5"
else
    # macOS兼容方式
    shasum -a 1 "$ARTIFACT_ID-$VERSION.aar" | cut -d' ' -f1 > "$ARTIFACT_ID-$VERSION.aar.sha1"
    shasum -a 1 "$ARTIFACT_ID-$VERSION.pom" | cut -d' ' -f1 > "$ARTIFACT_ID-$VERSION.pom.sha1"
    md5 "$ARTIFACT_ID-$VERSION.aar" | cut -d' ' -f4 > "$ARTIFACT_ID-$VERSION.aar.md5"
    md5 "$ARTIFACT_ID-$VERSION.pom" | cut -d' ' -f4 > "$ARTIFACT_ID-$VERSION.pom.md5"
fi

cd - > /dev/null

echo ""
echo "✅ 本地Maven仓库创建成功!"
echo "仓库位置: $LOCAL_REPO"
echo ""
echo "生成的文件:"
find "$LOCAL_REPO" -type f | sort

echo ""
echo "=== 发布到公网仓库指南 ==="
echo ""
echo "1. GitHub Packages发布:"
echo "   - 将 $LOCAL_REPO 目录上传到GitHub仓库"
echo "   - 在仓库设置中启用Packages功能"
echo "   - 其他项目依赖方式:"
echo "     implementation '$GROUP_ID:$ARTIFACT_ID:$VERSION'"
echo ""
echo "2. 手动上传到Maven Central:"
echo "   - 注册Sonatype账号 (https://issues.sonatype.org)"
echo "   - 申请发布权限"
echo "   - 使用Nexus Staging Upload工具上传"
echo ""
echo "3. 使用本地仓库（开发测试）:"
echo "   在项目的 build.gradle 中添加:"
echo "   repositories {"
echo "       maven { url uri('$LOCAL_REPO') }"
echo "   }"
echo "   dependencies {"
echo "       implementation '$GROUP_ID:$ARTIFACT_ID:$VERSION'"
echo "   }"
echo ""
echo "=== 发布完成 ==="