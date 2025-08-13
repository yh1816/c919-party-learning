#!/bin/bash

echo "🚀 C919党建学习平台 - GitHub Pages 部署脚本"
echo "=========================================="

# 检查Git配置
echo "📋 检查Git配置..."
if [ "$(git config --global user.name)" = "你的GitHub用户名" ] || [ -z "$(git config --global user.name)" ]; then
    echo "❌ Git用户名未正确配置"
    echo "请输入您的GitHub用户名："
    read github_username
    git config --global user.name "$github_username"
    echo "✅ Git用户名已设置为: $github_username"
fi

if [ "$(git config --global user.email)" = "你的GitHub邮箱" ] || [ -z "$(git config --global user.email)" ]; then
    echo "❌ Git邮箱未正确配置"
    echo "请输入您的GitHub邮箱："
    read github_email
    git config --global user.email "$github_email"
    echo "✅ Git邮箱已设置为: $github_email"
fi

# 获取GitHub用户名
github_username=$(git config --global user.name)
echo ""
echo "🎯 当前GitHub用户名: $github_username"
echo ""

# 创建GitHub仓库
echo "📝 正在创建GitHub仓库..."
echo "仓库名: c919-party-learning"
echo "描述: C919党建学习平台"
echo ""

# 使用GitHub CLI创建仓库（如果安装了）
if command -v gh &> /dev/null; then
    echo "🔧 使用GitHub CLI创建仓库..."
    gh repo create c919-party-learning --public --description "C919党建学习平台" --source=. --remote=origin --push
else
    echo "⚠️  GitHub CLI未安装，请手动创建仓库"
    echo ""
    echo "📋 请按照以下步骤手动创建GitHub仓库："
    echo "1. 访问: https://github.com/new"
    echo "2. 仓库名: c919-party-learning"
    echo "3. 描述: C919党建学习平台"
    echo "4. 选择: Public"
    echo "5. 不要勾选 'Add a README file'"
    echo "6. 点击 'Create repository'"
    echo ""
    echo "创建完成后，请按回车键继续..."
    read -r
    
    # 设置远程仓库
    echo "🔗 设置远程仓库..."
    git remote add origin "https://github.com/$github_username/c919-party-learning.git"
    
    # 推送代码
    echo "📤 推送代码到GitHub..."
    git push -u origin main
fi

echo ""
echo "✅ 代码推送完成！"
echo ""
echo "🌐 接下来请启用GitHub Pages："
echo "1. 访问: https://github.com/$github_username/c919-party-learning"
echo "2. 点击 'Settings' 标签"
echo "3. 左侧菜单选择 'Pages'"
echo "4. Source 选择 'Deploy from a branch'"
echo "5. Branch 选择 'main'"
echo "6. 点击 'Save'"
echo ""
echo "🎉 部署完成后，您的网站将可通过以下地址访问："
echo "https://$github_username.github.io/c919-party-learning/"
echo ""
echo "⏳ 请等待几分钟让GitHub Pages完成部署..." 