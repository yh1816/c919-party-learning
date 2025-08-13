# GitHub Pages 部署说明

## 已完成步骤 ✅
1. ✅ 创建项目目录
2. ✅ 初始化Git LFS
3. ✅ 复制HTML和视频文件
4. ✅ 创建README文件
5. ✅ 初始化Git仓库
6. ✅ 提交代码到本地仓库

## 接下来需要完成的步骤

### 1. 在GitHub上创建新仓库
1. 访问 https://github.com/new
2. 仓库名: `c919-party-learning`
3. 描述: `C919党建学习平台`
4. 选择: `Public`
5. **不要勾选** "Add a README file"
6. 点击 "Create repository"

### 2. 连接远程仓库并推送代码
在终端中运行以下命令（替换 `YOUR_USERNAME` 为您的GitHub用户名）：

```bash
cd /Users/mac/Desktop/c919-party-learning
git remote add origin https://github.com/YOUR_USERNAME/c919-party-learning.git
git push -u origin main
```

### 3. 启用GitHub Pages
1. 在GitHub仓库页面点击 "Settings" 标签
2. 左侧菜单选择 "Pages"
3. Source 选择 "Deploy from a branch"
4. Branch 选择 "main"
5. 点击 "Save"

### 4. 等待部署完成
- GitHub Pages 部署通常需要几分钟时间
- 部署完成后，您会收到通知邮件
- 或者可以在仓库的 "Actions" 标签中查看部署状态

## 最终访问地址
部署完成后，您的网站将可通过以下地址访问：
```
https://YOUR_USERNAME.github.io/c919-party-learning/
```

## 注意事项
- 视频文件通过Git LFS管理，确保可以正常播放
- 如果遇到问题，请检查GitHub Pages设置
- 首次访问可能需要一些时间来加载视频文件

## 故障排除
如果遇到问题：
1. 检查GitHub Pages设置是否正确
2. 确认仓库是公开的
3. 检查Actions标签中的部署日志
4. 确保所有文件都已正确推送 