echo off
chcp 65001 >nul
echo ========================================
echo   图书馆管理系统 - 一键打包部署脚本
echo ========================================
echo.

REM 设置项目路径
set PROJECT_DIR=C:\Users\mechrevo\IdeaProjects\untitled2
set TOMCAT_DIR=D:\apache-tomcat-9.0.xx

echo [1/5] 进入项目目录...
cd /d %PROJECT_DIR%
if errorlevel 1 (
    echo ❌ 错误：项目目录不存在！
    pause
    exit /b 1
)
echo ✅ 成功进入项目目录
echo.

echo [2/5] 清理旧文件...
call mvn clean
if errorlevel 1 (
    echo ❌ 错误：Maven clean失败！
    pause
    exit /b 1
)
echo ✅ 清理完成
echo.

echo [3/5] 打包WAR文件...
call mvn package -DskipTests
if errorlevel 1 (
    echo ❌ 错误：Maven package失败！
    pause
    exit /b 1
)
echo ✅ WAR包打包成功
echo.

echo [4/5] 检查Tomcat目录...
if not exist "%TOMCAT_DIR%" (
    echo ⚠️  警告：Tomcat目录不存在，请修改脚本中的TOMCAT_DIR变量
    echo    当前设置：%TOMCAT_DIR%
    pause
    goto :manual_deploy
)
echo ✅ Tomcat目录存在
echo.

echo [5/5] 部署到Tomcat...
if exist "%TOMCAT_DIR%\webapps\untitled2.war" (
    echo    删除旧WAR包...
    del /F /Q "%TOMCAT_DIR%\webapps\untitled2.war"
)
if exist "%TOMCAT_DIR%\webapps\untitled2" (
    echo    删除旧部署目录...
    rmdir /S /Q "%TOMCAT_DIR%\webapps\untitled2"
)
copy "%PROJECT_DIR%\target\untitled2.war" "%TOMCAT_DIR%\webapps\" >nul
echo ✅ WAR包已复制到Tomcat
echo.

:manual_deploy
echo ========================================
echo   部署完成！
echo ========================================
echo.
echo 下一步操作：
echo 1. 启动Tomcat（如果未运行）
echo    %TOMCAT_DIR%\bin\startup.bat
echo.
echo 2. 访问系统
echo    http://localhost:8080/untitled2/login
echo.
echo 3. 默认账户
echo    管理员：admin / 123456
echo    用户：user1 / 123456
echo.
pause
