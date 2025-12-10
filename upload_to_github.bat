@echo off
chcp 65001 >nul
echo.
echo ========================================
echo 第7章项目 - GitHub 上传脚本
echo ========================================
echo.

REM 检查是否在Git仓库中
if not exist ".git" (
    echo 📦 初始化Git仓库...
    git init
    echo.
)

REM 配置Git用户信息（如果需要）
echo 🔧 检查Git配置...
git config user.name >nul 2>&1
if errorlevel 1 (
    echo ⚠️  请设置您的Git用户信息：
    echo    git config --global user.name "您的用户名"
    echo    git config --global user.email "您的邮箱"
    echo.
    set /p username="请输入您的Git用户名: "
    set /p email="请输入您的Git邮箱: "
    git config user.name "%username%"
    git config user.email "%email%"
    echo ✅ Git配置完成！
    echo.
)

REM 添加所有文件
echo 📝 添加文件到暂存区...
git add .
if errorlevel 1 (
    echo ❌ 添加文件失败！
    pause
    exit /b 1
)

REM 检查是否有更改
git diff --cached --quiet
if errorlevel 1 (
    echo 💾 提交更改...
    git commit -m "📊 上传第7章交互式数据可视化项目

🎨 包含功能：
• 6种交互式图表（3D散点图、3D线框图、地图、动画等）
• 完整的主题和字体系统
• 实时数据编辑和统计功能
• 响应式设计，支持移动端

📚 基于教材第7章内容完整实现"
    if errorlevel 1 (
        echo ❌ 提交失败！
        pause
        exit /b 1
    )
    echo ✅ 提交成功！
) else (
    echo ℹ️  没有新的更改需要提交
)

REM 检查是否已连接远程仓库
git remote get-url origin >nul 2>&1
if errorlevel 1 (
    echo.
    echo 🔗 连接到GitHub远程仓库...
    set /p repo_url="请输入您的GitHub仓库URL (https://github.com/用户名/仓库名.git): "
    git remote add origin "%repo_url%"
    if errorlevel 1 (
        echo ❌ 连接远程仓库失败！
        pause
        exit /b 1
    )
    echo ✅ 远程仓库连接成功！
)

REM 推送到GitHub
echo.
echo 🚀 推送到GitHub...
git push -u origin main
if errorlevel 1 (
    echo.
    echo ⚠️  推送失败！可能的原因：
    echo    1. 仓库不存在
    echo    2. 没有访问权限
    echo    3. 网络连接问题
    echo    4. 需要身份验证
    echo.
    echo 💡 解决方案：
    echo    1. 确认GitHub仓库已创建
    echo    2. 检查仓库URL是否正确
    echo    3. 确保有推送权限
    echo    4. 配置GitHub Personal Access Token
    echo.
    set /p retry="是否重试推送？(y/n): "
    if /i "%retry%"=="y" (
        git push -u origin main
        if errorlevel 1 (
            echo ❌ 重试失败！
            pause
            exit /b 1
        )
    ) else (
        echo ❌ 上传已取消
        pause
        exit /b 1
    )
)

echo.
echo ✅ 第7章项目上传成功！
echo.
echo 🌟 接下来您可以：
echo    1. 在GitHub仓库设置中启用GitHub Pages
echo    2. 选择源文件为chapter7-interactive-visualization.html
echo    3. 通过GitHub提供的URL在线访问
echo.
echo 📱 项目地址：您的GitHub仓库URL
echo 🌐 在线地址：您的GitHub Pages URL
echo.
echo 感谢使用第7章交互式数据可视化项目！
echo.

REM 询问是否立即打开仓库
set /p open_repo="是否立即打开GitHub仓库？(y/n): "
if /i "%open_repo%"=="y" (
    git remote get-url origin > repo_url.txt
    set /p repo_url=<repo_url.txt
    start "" "%repo_url%"
    del repo_url.txt
)

pause