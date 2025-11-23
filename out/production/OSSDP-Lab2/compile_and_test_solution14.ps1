# PowerShell 脚本：单独编译 Solution14 和测试文件

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "编译 Solution14 和测试文件" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 检查 Java 是否安装
$javacPath = Get-Command javac -ErrorAction SilentlyContinue
if (-not $javacPath) {
    Write-Host "错误: 找不到 javac 命令，请确保 Java 已安装并配置在 PATH 中" -ForegroundColor Red
    Read-Host "按 Enter 键退出"
    exit 1
}

# 查找 JUnit jar 文件
$junitJar = $null
$hamcrestJar = $null

$possibleJunitPaths = @(
    "$env:USERPROFILE\.m2\repository\junit\junit\4.13.1\junit-4.13.1.jar",
    "$env:USERPROFILE\.m2\repository\junit\junit\4.13.2\junit-4.13.2.jar",
    "$env:USERPROFILE\.m2\repository\junit\junit\4.12\junit-4.12.jar"
)

foreach ($path in $possibleJunitPaths) {
    if (Test-Path $path) {
        $junitJar = $path
        $version = Split-Path (Split-Path (Split-Path (Split-Path $path))) -Leaf
        $hamcrestJar = "$env:USERPROFILE\.m2\repository\org\hamcrest\hamcrest-core\1.3\hamcrest-core-1.3.jar"
        if (-not (Test-Path $hamcrestJar)) {
            $hamcrestJar = "$env:USERPROFILE\.m2\repository\org\hamcrest\hamcrest-core\1.1\hamcrest-core-1.1.jar"
        }
        break
    }
}

if (-not $junitJar) {
    Write-Host "警告: 找不到 JUnit jar 文件" -ForegroundColor Yellow
    Write-Host "请手动输入 JUnit jar 文件路径，或按 Enter 跳过测试运行" -ForegroundColor Yellow
    $junitJar = Read-Host "JUnit jar 路径"
    if ([string]::IsNullOrWhiteSpace($junitJar)) {
        Write-Host "跳过测试运行" -ForegroundColor Yellow
    }
}

if ($junitJar) {
    Write-Host "找到 JUnit: $junitJar" -ForegroundColor Green
    if ($hamcrestJar -and (Test-Path $hamcrestJar)) {
        Write-Host "找到 Hamcrest: $hamcrestJar" -ForegroundColor Green
    }
}
Write-Host ""

# 创建输出目录
if (-not (Test-Path "test_output")) {
    New-Item -ItemType Directory -Path "test_output" | Out-Null
}

# 编译 Solution14.java
Write-Host "[1/2] 编译 Solution14.java..." -ForegroundColor Yellow
$compile1 = & javac -d test_output Solution14.java 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "编译 Solution14.java 失败！" -ForegroundColor Red
    Write-Host $compile1
    Read-Host "按 Enter 键退出"
    exit 1
}
Write-Host "✓ Solution14.java 编译成功" -ForegroundColor Green

# 编译测试文件
if ($junitJar) {
    Write-Host "[2/2] 编译 Solution14Test2023112608.java..." -ForegroundColor Yellow
    $classpath = "test_output;$junitJar"
    if ($hamcrestJar -and (Test-Path $hamcrestJar)) {
        $classpath += ";$hamcrestJar"
    }
    $compile2 = & javac -d test_output -cp $classpath Solution14Test2023112608.java 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-Host "编译测试文件失败！" -ForegroundColor Red
        Write-Host $compile2
        Read-Host "按 Enter 键退出"
        exit 1
    }
    Write-Host "✓ Solution14Test2023112608.java 编译成功" -ForegroundColor Green
    Write-Host ""
    
    # 运行测试
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "运行测试..." -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    & java -cp $classpath org.junit.runner.JUnitCore Solution14Test2023112608
} else {
    Write-Host "跳过测试编译（未找到 JUnit）" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "完成！" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Read-Host "按 Enter 键退出"

