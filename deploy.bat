@echo off
chcp 65001 >nul
echo ========================================
echo   图书馆管理系统 - 一键部署脚本
echo ========================================
echo.

REM 检查MySQL是否运行
echo [1/4] 检查MySQL服务...
sc query MySQL80 | find "RUNNING" >nul
if %errorlevel% neq 0 (
    echo ⚠️  MySQL服务未运行，请先启动MySQL！
    pause
    exit /b 1
)
echo ✓ MySQL服务正在运行
echo.

REM 导入数据库
echo [2/4] 导入数据库...
set /p mysql_user="请输入MySQL用户名 (默认root): "
if "%mysql_user%"=="" set mysql_user=root

set /p mysql_pass="请输入MySQL密码: "

mysql -u %mysql_user% -p%mysql_pass% < database\library_management.sql
if %errorlevel% neq 0 (
    echo ✗ 数据库导入失败！
    pause
    exit /b 1
)
echo ✓ 数据库导入成功
echo.

REM 检查Java环境
echo [3/4] 检查Java环境...
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ✗ Java未安装或未配置环境变量！
    pause
    exit /b 1
)
echo ✓ Java环境正常
echo.

REM Maven打包
echo [4/4] Maven打包项目...
call mvn clean package -DskipTests
if %errorlevel% neq 0 (
    echo ✗ 打包失败！
    pause
    exit /b 1
)
echo ✓ 打包成功
echo.

echo ========================================
echo   部署完成！
echo ========================================
echo.
echo WAR包位置: target\untitled2.war
echo.
echo 下一步操作:
echo 1. 将 target\untitled2.war 复制到 Tomcat 的 webapps 目录
echo 2. 启动 Tomcat
echo 3. 访问 http://localhost:8080/untitled2/login
echo.
echo 默认账户:
echo   管理员: 王建国 / admin123
echo   读者:   张明华 / user123
echo.
pause
