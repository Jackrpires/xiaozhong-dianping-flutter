# Flutter Web 部署指南

## 快速部署步骤

### 步骤 1：创建 GitHub 仓库

1. 访问 https://github.com/new
2. 仓库名称：`xiaozhong-dianping-flutter`
3. 选择 **Public**（GitHub Pages 免费版需要公开仓库）
4. 点击 "Create repository"

### 步骤 2：上传代码到 GitHub

在本地项目目录打开 PowerShell：

```powershell
cd C:\Users\Gusto\.openclaw\workspace-explore\xiaozhong-dianping-flutter

# 初始化 Git
git init

# 添加所有文件
git add .

# 提交
git commit -m "Initial Flutter Web commit"

# 连接远程仓库（替换 YOUR_USERNAME 为你的 GitHub 用户名）
git remote add origin https://github.com/YOUR_USERNAME/xiaozhong-dianping-flutter.git

# 推送到 main 分支
git branch -M main
git push -u origin main
```

### 步骤 3：启用 GitHub Pages

1. 打开 GitHub 仓库页面
2. 点击 **Settings** 标签
3. 左侧菜单选择 **Pages**
4. **Source** 选择 "GitHub Actions"
5. 保存

### 步骤 4：触发自动部署

GitHub Actions 会自动检测 `.github/workflows/deploy-web.yml` 文件并运行。

或者手动触发：
1. 点击仓库的 **Actions** 标签
2. 选择 "Build and Deploy Flutter Web"
3. 点击 "Run workflow"

### 步骤 5：访问网站

部署完成后（约 5-10 分钟），访问：

```
https://YOUR_USERNAME.github.io/xiaozhong-dianping-flutter/
```

## 在 iPhone 上测试

1. 用 iPhone Safari 打开上面的链接
2. 点击底部分享按钮
3. 选择 "添加到主屏幕"
4. 现在可以像原生 App 一样从桌面打开

## 注意事项

- 首次部署可能需要几分钟
- GitHub Pages 免费版有流量限制（适合测试）
- Flutter Web 不支持所有原生功能（如相机、GPS 需要额外配置）

## 更新代码

修改代码后重新部署：

```powershell
git add .
git commit -m "Update UI"
git push
```

GitHub Actions 会自动重新构建并部署。