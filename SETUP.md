# Maven仓库发布认证配置指南

## 1. 本地测试（无需认证）

首先测试本地发布是否正常：

```bash
# 给gradlew添加执行权限
chmod +x gradlew

# 发布到本地Maven仓库
./gradlew publishToLocal
```

发布成功后，检查 `build/repo` 目录确认文件结构正确。

## 2. GitHub Packages 认证配置

### 步骤1：创建GitHub Personal Access Token

1. 登录GitHub，进入 Settings → Developer settings → Personal access tokens
2. 点击 "Generate new token"
3. 设置权限：
   - `repo` (全部)
   - `write:packages`
   - `read:packages`
   - `delete:packages`
4. 生成token并保存

### 步骤2：配置认证信息

**方式一：项目级配置（推荐用于CI/CD）**

在项目根目录创建 `local.properties` 文件（已添加到.gitignore）：

```properties
# local.properties
gpr.user=你的GitHub用户名
gpr.key=你的GitHub Token
```

**方式二：全局配置**

在 `~/.gradle/gradle.properties` 文件中添加：

```properties
# ~/.gradle/gradle.properties
gpr.user=你的GitHub用户名
gpr.key=你的GitHub Token
```

**方式三：环境变量**

```bash
# 设置环境变量
export GITHUB_USERNAME=你的GitHub用户名
export GITHUB_TOKEN=你的GitHub Token
```

### 步骤3：更新仓库URL

在 `sfpaysdk/build.gradle` 中，将 `YOUR_USERNAME` 和 `YOUR_REPO` 替换为实际值：

```gradle
maven {
    name = 'github'
    url = uri("https://maven.pkg.github.com/你的用户名/你的仓库名")
    // ...
}
```

## 3. Sonatype Maven Central 认证配置

### 步骤1：注册Sonatype账号

1. 访问 https://issues.sonatype.org 注册账号
2. 申请发布权限（需要创建issue申请）
3. 等待审核通过

### 步骤2：配置认证信息

在 `~/.gradle/gradle.properties` 中添加：

```properties
# ~/.gradle/gradle.properties
sonatypeUsername=你的Sonatype用户名
sonatypePassword=你的Sonatype密码
```

## 4. 发布命令

### 本地测试发布
```bash
./gradlew publishToLocal
```

### GitHub Packages发布
```bash
./gradlew publishToGitHub
```

### Maven Central发布
```bash
./gradlew publishToMavenCentral
```

## 5. 验证发布结果

### GitHub Packages
访问：`https://github.com/你的用户名/你的仓库名/packages`

### Maven Central
访问：`https://search.maven.org/` 搜索 `com.sfpay:sfpaysdk`

## 6. 其他开发者使用方式

发布成功后，其他开发者可以通过以下方式依赖：

### GitHub Packages
```gradle
repositories {
    maven {
        url = uri("https://maven.pkg.github.com/你的用户名/你的仓库名")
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

## 注意事项

1. **安全第一**：不要将认证信息提交到版本控制
2. **测试先行**：先发布到本地测试，确认无误后再发布到公网
3. **版本管理**：每次发布需要更新版本号
4. **审核时间**：Maven Central发布需要1-2个工作日审核