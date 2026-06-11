@echo off
cd /d "%~dp0src\main\java\com\library\dao"
if exist "BorrowDAO.java" del "BorrowDAO.java"
ren "BorrowDAO_new.java" "BorrowDAO.java"
echo 文件重命名完成!
pause
