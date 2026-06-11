# 图书馆管理系统 - CSS样式自动部署脚本
# 此脚本会将所有静态资源复制到Smart Tomcat部署目录

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "图书馆管理系统 - CSS样式自动部署工具" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$projectRoot = "C:\Users\mechrevo\IdeaProjects\untitled2"
$webappSource = "$projectRoot\src\main\webapp"
$deployTarget = "$projectRoot\.smarttomcat\untitled2\webapps\untitled2"

Write-Host "[1/4] 检查源目录..." -ForegroundColor Yellow
if (-not (Test-Path $webappSource)) {
    Write-Host "错误: 找不到源目录 $webappSource" -ForegroundColor Red
    exit 1
}
Write-Host "✓ 源目录存在" -ForegroundColor Green

Write-Host ""
Write-Host "[2/4] 创建部署目录..." -ForegroundColor Yellow
if (Test-Path $deployTarget) {
    Write-Host "部署目录已存在，将覆盖现有文件" -ForegroundColor Yellow
    Remove-Item $deployTarget -Recurse -Force
}
New-Item -ItemType Directory -Path $deployTarget -Force | Out-Null
Write-Host "✓ 部署目录创建成功" -ForegroundColor Green

Write-Host ""
Write-Host "[3/4] 复制文件..." -ForegroundColor Yellow
Copy-Item -Path "$webappSource\*" -Destination $deployTarget -Recurse -Force
Write-Host "✓ 文件复制完成" -ForegroundColor Green

Write-Host ""
Write-Host "[4/4] 验证CSS文件..." -ForegroundColor Yellow
$cssFile = "$deployTarget\css\style.css"
if (Test-Path $cssFile) {
    $cssSize = (Get-Item $cssFile).Length
    Write-Host "✓ CSS文件存在，大小: $cssSize 字节" -ForegroundColor Green
    
    # 读取CSS文件前几行验证内容
    $firstLine = Get-Content $cssFile -TotalCount 1
    if ($firstLine -match "图书馆管理系统") {
        Write-Host "✓ CSS文件内容正确" -ForegroundColor Green
    } else {
        Write-Host "⚠ CSS文件内容可能不正确" -ForegroundColor Yellow
    }
} else {
    Write-Host "✗ CSS文件未找到！" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "部署完成！" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "下一步操作：" -ForegroundColor Yellow
Write-Host "1. 重启Tomcat服务器" -ForegroundColor White
Write-Host "2. 清除浏览器缓存（Ctrl + Shift + Delete）" -ForegroundColor White
Write-Host "3. 访问: http://localhost:8080/untitled2/login" -ForegroundColor White
Write-Host "4. 强制刷新（Ctrl + F5）" -ForegroundColor White
Write-Host ""
Write-Host "如果仍然没有样式，请检查：" -ForegroundColor Yellow
Write-Host "- Network标签中style.css的状态码是否为200" -ForegroundColor White
Write-Host "- 直接访问 /untitled2/css/style.css 是否能看到CSS代码" -ForegroundColor White
Write-Host ""

Pause
