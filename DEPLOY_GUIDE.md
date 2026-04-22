# isoftstone Pay SDK 发布指南

## 已完成的配置

✅ **所有配置文件已更新完成，使用您提供的参数：

- **group_id**: `zhaoweichuang`
- **artifact_id**: `isoftstone`
- **version**: `1.4.1`
- **github_username**: `HowChuang`
- **repo_name**: `fengsheng_pay`
- **aar_file**: `sfpaysdk-android-V1.4.1-release.aar`

## 下一步操作步骤

### 1. 推送到 GitHub

首先确保代码已提交到本地 Git，现在需要推送到远程仓库：

```bash
git push -u origin main
```

### 2. 创建发布标签并推送到 GitHub

```bash
# 创建发布标签
git tag v1.4.1

# 推送标签到 GitHub（这会触发 GitHub Actions 自动发布）
git push origin v1.4.1
```

### 3. 查看发布流程

推送标签后，GitHub Actions 会自动：
1. 运行发布工作流
2. 将 SDK 发布到 GitHub Packages
3. 其他人就可以通过远程依赖使用

## 其他人如何使用您的 SDK

### 配置认证信息

在 `~/.gradle/gradle.properties` 中添加：

```properties
gpr.user=GitHub用户名
gpr.key=GitHub Personal Access Token
```

或者使用环境变量：

```bash
export GITHUB_USERNAME=您的GitHub用户名
export GITHUB_TOKEN=您的GitHub Personal Access Token
```

### 在项目中添加依赖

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

## 重要链接

- **🏠 仓库主页**: https://github.com/HowChuang/fengsheng_pay
- **📊 Actions 状态**: https://github.com/HowChuang/fengsheng_pay/actions
- **📦 Packages 页面**: https://github.com/HowChuang/fengsheng_pay/packages

## 获取 GitHub Personal Access Token

1. 访问: https://github.com/settings/tokens
2. 点击 "Generate new token"
3. 勾选以下权限:
   - `repo` (全部)
   - `write:packages`
   - `read:packages`
   - `delete:packages`
4. 生成并保存 token

## 本地开发测试

如果需要先在本地测试，可以运行：

```bash
./publish.sh
```

这会在 `local-maven-repo/` 目录生成本地 Maven 仓库，可以在本地项目中测试依赖。

## 完整命令总结

```bash
# 1. 推送到主分支
git push -u origin main

# 2. 创建并推送发布标签
git tag v1.4.1
git push origin v1.4.1
```

发布完成后，就可以在其他项目中使用：

```gradle
implementation 'zhaoweichuang:isoftstone:1.4.1'
```
