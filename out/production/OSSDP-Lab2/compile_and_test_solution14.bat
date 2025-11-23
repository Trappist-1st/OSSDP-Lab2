@echo off
REM 单独编译 Solution14 和测试文件的脚本
REM 这个脚本会单独编译这两个文件，不受其他文件编译错误影响

echo ========================================
echo 编译 Solution14 和测试文件
echo ========================================

REM 设置变量
set JAVA_HOME=%JAVA_HOME%
if "%JAVA_HOME%"=="" (
    echo 警告: JAVA_HOME 未设置，尝试使用系统默认 Java
    where javac >nul 2>&1
    if errorlevel 1 (
        echo 错误: 找不到 javac 命令，请确保 Java 已安装并配置在 PATH 中
        pause
        exit /b 1
    )
)

REM 查找 JUnit jar 文件（通常在用户目录下的 .m2/repository）
set JUNIT_JAR=
set HAMCREST_JAR=

REM 尝试常见的 Maven 仓库路径
if exist "%USERPROFILE%\.m2\repository\junit\junit\4.13.1\junit-4.13.1.jar" (
    set JUNIT_JAR=%USERPROFILE%\.m2\repository\junit\junit\4.13.1\junit-4.13.1.jar
    set HAMCREST_JAR=%USERPROFILE%\.m2\repository\org\hamcrest\hamcrest-core\1.3\hamcrest-core-1.3.jar
) else if exist "%USERPROFILE%\.m2\repository\junit\junit\4.13.2\junit-4.13.2.jar" (
    set JUNIT_JAR=%USERPROFILE%\.m2\repository\junit\junit\4.13.2\junit-4.13.2.jar
    set HAMCREST_JAR=%USERPROFILE%\.m2\repository\org\hamcrest\hamcrest-core\1.3\hamcrest-core-1.3.jar
) else (
    echo 警告: 找不到 JUnit jar 文件
    echo 请手动设置 JUNIT_JAR 和 HAMCREST_JAR 变量
    echo 或者从 https://junit.org/junit4/ 下载 JUnit 4
    pause
    exit /b 1
)

echo 找到 JUnit: %JUNIT_JAR%
echo 找到 Hamcrest: %HAMCREST_JAR%
echo.

REM 创建临时输出目录
if not exist "test_output" mkdir test_output

REM 编译 Solution14.java
echo [1/2] 编译 Solution14.java...
javac -d test_output Solution14.java
if errorlevel 1 (
    echo 编译 Solution14.java 失败！
    pause
    exit /b 1
)
echo ✓ Solution14.java 编译成功

REM 编译测试文件
echo [2/2] 编译 Solution14Test2023112608.java...
javac -d test_output -cp "test_output;%JUNIT_JAR%;%HAMCREST_JAR%" Solution14Test2023112608.java
if errorlevel 1 (
    echo 编译测试文件失败！
    pause
    exit /b 1
)
echo ✓ Solution14Test2023112608.java 编译成功
echo.

echo ========================================
echo 编译完成！可以使用以下命令运行测试：
echo ========================================
echo java -cp "test_output;%JUNIT_JAR%;%HAMCREST_JAR%" org.junit.runner.JUnitCore Solution14Test2023112608
echo.
echo 或者按任意键自动运行测试...
pause >nul

REM 运行测试
echo.
echo ========================================
echo 运行测试...
echo ========================================
java -cp "test_output;%JUNIT_JAR%;%HAMCREST_JAR%" org.junit.runner.JUnitCore Solution14Test2023112608

echo.
echo ========================================
echo 完成！
echo ========================================
pause

