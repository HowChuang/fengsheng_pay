# SF Pay SDK Android

SF Pay Android SDK 发布到 Maven 仓库的完整流程。

## 快速开始

### 1. 本地测试发布

```bash
# 发布到本地Maven仓库进行测试
./gradlew publishToLocal
```

发布成功后，可以在 `build/repo` 目录查看生成的Maven仓库结构。

### 2. 发布到公网Maven仓库

#### 选项一：GitHub Packages（推荐）

1. 在GitHub上创建仓库
2. 配置认证信息：
   ```bash
   # 在 ~/.gradle/gradle.properties 或项目根目录的 gradle.properties 中配置
   gpr.user=your_github_username
   gpr.key=your_github_token
   ```

3. 发布：
   ```bash
   ./gradlew publishToGitHub
   ```

#### 选项二：Sonatype Maven Central

1. 注册Sonatype账号并申请发布权限
2. 配置认证信息：
   ```bash
   # 在 ~/.gradle/gradle.properties 中配置
   sonatypeUsername=your_sonatype_username
   sonatypePassword=your_sonatype_password
   ```

3. 发布：
   ```bash
   ./gradlew publishToMavenCentral
   ```

## 依赖使用

发布成功后，其他项目可以通过以下方式依赖：

### GitHub Packages

```gradle
repositories {
    maven {
        url = uri("https://maven.pkg.github.com/YOUR_USERNAME/YOUR_REPO")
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

### Maven Central

```gradle
repositories {
    mavenCentral()
}

dependencies {
    implementation 'com.sfpay:sfpaysdk:1.4.1'
}
```

## 项目结构

```
├── sfpaysdk-android-V1.4.1-release.aar  # 原始AAR文件
├── build.gradle                         # 根项目配置
├── settings.gradle                      # 项目设置
├── gradle.properties                   # Gradle属性配置
├── gradlew                            # Gradle包装器
└── sfpaysdk/                          # 库模块
    └── build.gradle                   # 库模块配置
```

## 配置说明

### 版本信息
- **groupId**: com.sfpay
- **artifactId**: sfpaysdk
- **version**: 1.4.1

### 发布配置
项目支持发布到多个仓库：
- 本地Maven仓库（测试用）
- GitHub Packages
- Sonatype Maven Central

## 注意事项

1. 发布前确保AAR文件完整可用
2. 公网发布需要相应的仓库认证信息
3. Maven Central发布需要审核，通常需要1-2个工作日
4. GitHub Packages发布即时生效