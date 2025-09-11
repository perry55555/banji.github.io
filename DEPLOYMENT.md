# 班级相册网站部署说明

## 部署步骤

1. 确保已安装Git和GitHub CLI（可选）
2. 运行部署脚本：
   ```bash
   ./deploy.sh
   ```
3. 如果未安装GitHub CLI，脚本会提示您：
   - 在GitHub上手动创建仓库
   - 设置远程仓库URL
   - 推送代码到GitHub
   - 在GitHub仓库设置中启用GitHub Pages

## 手动部署步骤

如果脚本无法自动完成部署，可以按照以下手动步骤操作：

1. 在GitHub上创建一个新的公共仓库，例如命名为"class-album"

2. 在本地仓库中设置远程仓库地址：
   ```bash
   git remote add origin https://github.com/your-github-username/class-album.git
   ```

3. 推送代码到GitHub：
   ```bash
   git push -u origin master
   ```

4. 启用GitHub Pages：
   - 访问仓库的设置页面：https://github.com/your-github-username/class-album/settings/pages
   - 在"GitHub Pages"部分，选择"master"分支作为源
   - 保存设置

5. 几分钟后，您的网站将可以通过以下URL访问：
   https://your-github-username.github.io/class-album/