# SF Pay SDK 远程依赖使用指南

## 🚀 快速开始（3步完成）

### 第一步：发布到GitHub Packages

**方法A：使用一键部署脚本（推荐）**

```bash
# 给脚本添加执行权限
chmod +x deploy.sh

# 运行部署脚本
./deploy.sh
```

脚本会引导您完成：
- Git仓库初始化
- GitHub仓库创建
- 自动发布到GitHub Packages

**方法B：手动发布**

```bash
# 1. 初始化Git仓库
git init
git add .
git commit -m "发布SF Pay SDK"

# 2. 创建GitHub仓库（在GitHub网页操作）
# 访问: https://github.com/new
# 仓库名: sfpaysdk-android
# 描述: SF Pay Android SDK

# 3. 设置远程仓库
git remote add origin https://github.com/你的用户名/sfpaysdk-android.git
git push -u origin main

# 4. 创建发布标签
git tag v1.4.1
git push origin v1.4.1
```

### 第二步：配置GitHub认证（可选）

在 `~/.gradle/gradle.properties` 文件中添加：

```properties
gpr.user=你的GitHub用户名
gpr.key=你的GitHub Personal Access Token
```

**获取GitHub Token：**
1. 访问: https://github.com/settings/tokens
2. 点击 "Generate new token"
3. 权限选择: `repo`, `write:packages`, `read:packages`
4. 生成并保存token

### 第三步：其他人使用远程依赖

在其他Android项目的 `build.gradle` 中添加：

```gradle
repositories {
    maven {
        url = uri("https://maven.pkg.github.com/你的用户名/sfpaysdk-android")
        credentials {
            username = project.findProperty("gpr.user") ?: System.getenv("GITHUB_USERNAME")
            password = project.findProperty("gpr.key") ?: System.getenv("GITHUB_TOKEN")
        }
    }
}

dependencies {
    implementation 'com.sfpay:sfpaysdk:1.4.1'
}
```

## 📦 依赖信息

- **Group ID**: `com.sfpay`
- **Artifact ID**: `sfpaysdk`
- **Version**: `1.4.1`
- **Package Type**: `aar`

## 🔗 重要链接

发布成功后，您可以访问：

- **📊 Actions状态**: https://github.com/你的用户名/sfpaysdk-android/actions
- **📦 Packages页面**: https://github.com/你的用户名/sfpaysdk-android/packages
- **🏠 仓库主页**: https://github.com/你的用户名/sfpaysdk-android

## 💡 使用示例

### 完整的Android项目配置

**项目级 build.gradle:**

```gradle
// build.gradle (Project)
buildscript {
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        classpath 'com.android.tools.build:gradle:8.1.0'
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
        
        // 添加SF Pay SDK仓库
        maven {
            url = uri("https://maven.pkg.github.com/你的用户名/sfpaysdk-android")
            credentials {
                username = project.findProperty("gpr.user") ?: System.getenv("GITHUB_USERNAME")
                password = project.findProperty("gpr.key") ?: System.getenv("GITHUB_TOKEN")
            }
        }
    }
}
```

**模块级 build.gradle:**

```gradle
// build.gradle (Module:app)
android {
    // ... Android配置
}

dependencies {
    implementation 'com.sfpay:sfpaysdk:1.4.1'
    
    // 其他依赖
    implementation 'androidx.appcompat:appcompat:1.6.1'
    implementation 'com.google.android.material:material:1.9.0'
}
```

### 环境变量方式（CI/CD推荐）

```bash
# 设置环境变量
export GITHUB_USERNAME=你的GitHub用户名
export GITHUB_TOKEN=你的GitHub Token
```

## 🛠️ 故障排除

### 常见问题

**1. 依赖下载失败**
```
Could not resolve: com.sfpay:sfpaysdk:1.4.1
```
**解决方案**: 检查GitHub认证信息是否正确

**2. 认证失败**
```
401 Unauthorized
```
**解决方案**: 重新生成GitHub Token，确保有正确权限

**3. 包不存在**
```
Could not find com.sfpay:sfpaysdk:1.4.1
```
**解决方案**: 检查GitHub仓库名和包发布状态

### 调试方法

```bash
# 清理Gradle缓存
./gradlew clean build --refresh-dependencies

# 查看依赖树
./gradlew app:dependencies

# 详细日志
./gradlew build --info
```

## 🔄 版本更新

当需要更新SDK版本时：

1. 修改 `publish.sh` 中的版本号
2. 运行 `./deploy.sh` 重新发布
3. 其他人更新依赖版本即可

## ✅ 优势总结

- **🚀 一键发布**: 自动化发布流程
- **🌐 远程依赖**: 无需手动导入libs
- **🔒 安全认证**: GitHub Token保护
- **📱 即时生效**: 发布后立即可用
- **🔄 版本管理**: 完整的版本控制

现在其他人就可以通过简单的 `implementation 'com.sfpay:sfpaysdk:1.4.1'` 来使用您的SDK了！