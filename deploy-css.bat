@echo off
echo 正在部署CSS文件到Tomcat...

REM 创建webapp目录
mkdir "C:\Users\mechrevo\IdeaProjects\untitled2\.smarttomcat\untitled2\webapps\untitled2" 2>nul

REM 复制CSS文件
xcopy /E /Y "C:\Users\mechrevo\IdeaProjects\untitled2\src\main\webapp\*" "C:\Users\mechrevo\IdeaProjects\untitled2\.smarttomcat\untitled2\webapps\untitled2\"

echo CSS文件部署完成！
echo 请重启Tomcat服务器
pause
