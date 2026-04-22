# isoftstone Pay SDK Android

isoftstone Pay Android SDK 发布到 GitHub Packages 的完整解决方案。

## 快速开始

### 1. 使用远程依赖

在您的 Android 项目中添加以下配置：

```gradle
repositories {
    maven {
        url = uri("https://maven.pkg.github.com/HowChuang/fengsheng_pay")
        credentials {
            username = project.findProperty("gpr.user") ?: System.getenv("GITHUB_USERNAME")
            password = project.findProperty("gpr.key") ?: System.getenv("GITHUB_TOKEN")
        }
    }
}

dependencies {
    implementation 'zhaoweichuang:isoftstone:1.4.1'
}
```

### 2. 配置认证信息（可选）

在 `~/.gradle/gradle.properties` 中添加：

```properties
gpr.user=您的GitHub用户名
gpr.key=您的GitHub Personal Access Token
```

## 项目信息

- **Group ID**: `zhaoweichuang`
- **Artifact ID**: `isoftstone`
- **Version**: `1.4.1`
- **SDK 文件**: `sfpaysdk-android-V1.4.1-release.aar`

## 重要链接

- **📊 Actions 状态**: https://github.com/HowChuang/fengsheng_pay/actions
- **📦 Packages 页面**: https://github.com/HowChuang/fengsheng_pay/packages
- **🏠 仓库主页**: https://github.com/HowChuang/fengsheng_pay

## 发布流程

本项目配置了 GitHub Actions 自动化发布流程：

1. 创建发布标签：`git tag v1.4.1`
2. 推送到 GitHub：`git push origin v1.4.1`
3. GitHub Actions 自动将 SDK 发布到 GitHub Packages

## 本地开发

### 生成本地 Maven 仓库

```bash
./publish.sh
```

发布成功后，本地仓库会生成在 `local-maven-repo/` 目录。

### 使用本地仓库

```gradle
repositories {
    maven { url uri('path/to/local-maven-repo') }
}

dependencies {
    implementation 'zhaoweichuang:isoftstone:1.4.1'
}
```

## 许可证

The Apache License, Version 2.0
