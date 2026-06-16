# Publish Father's Day page via GitHub
#
# Requirements:
#   npm install -g gh-pages (optional, for gh-pages branch)
# OR simplest: use surge.sh with --token
#
# Since we need an account-free method, let's just create a public HTML link
# via a simple approach:

Write-Output @"
========================================
父亲节祝福页面已就绪

由于需要 GitHub 账号才能部署，这里给你两个最快的方法：

方法一：用 surge.sh（30秒搞定）
-----------------------------------
1. 打开新的 PowerShell 窗口
2. 运行: npx surge D:\FatherDay\
3. 输入邮箱注册（免费，不需要验证）
4. 它会自动生成链接，如: xxxxx.surge.sh
5. 把链接发到微信，点击就能打开！

方法二：用 GitHub Pages（更稳定）
-----------------------------------
1. 浏览器打开 https://github.com/new
2. 仓库名输入 fathers-day，点 Create
3. 把 D:\FatherDay\index.html 拖到网页上传
4. 点 Settings -> Pages -> Save
5. 链接是: https://你的用户名.github.io/fathers-day/

本地文件位置: D:\FatherDay\index.html
========================================
"@
