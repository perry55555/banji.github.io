#!/bin/bash

# 班级相册网站部署脚本

# 设置变量
REPO_NAME="class-album"
GITHUB_USERNAME="your-github-username"

# 检查是否已安装Git
if ! command -v git &> /dev/null
then
    echo "错误: 未安装Git"
    exit 1
fi

# 检查GitHub CLI是否已安装
if command -v gh &> /dev/null
then
    echo "使用GitHub CLI创建仓库..."
    gh repo create $REPO_NAME --public --push
else
    echo "GitHub CLI未安装，将使用传统方式部署"
    
    # 检查是否已设置远程仓库
    if ! git remote get-url origin &> /dev/null
    then
        echo "请先在GitHub上手动创建仓库 $REPO_NAME"
        echo "然后运行以下命令设置远程仓库:"
        echo "git remote add origin https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
        echo "请按回车键继续..."
        read
    fi
    
    # 推送代码到GitHub
    echo "推送代码到GitHub..."
    git push -u origin master
    
    echo "代码已推送到GitHub"
    echo "请在GitHub仓库设置中启用GitHub Pages:"
    echo "1. 访问 https://github.com/$GITHUB_USERNAME/$REPO_NAME/settings/pages"
    echo "2. 选择master分支作为源"
    echo "3. 保存设置"
fi

echo "部署脚本执行完成"