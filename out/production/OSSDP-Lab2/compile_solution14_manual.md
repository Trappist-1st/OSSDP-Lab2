# 单独编译 Solution14 和测试文件的方法

## 方法 1: 使用提供的批处理脚本（推荐）

直接运行 `compile_and_test_solution14.bat` 文件即可。

## 方法 2: 手动命令行编译

### 步骤 1: 找到 JUnit jar 文件路径

JUnit jar 文件通常在以下位置之一：
- `%USERPROFILE%\.m2\repository\junit\junit\4.13.1\junit-4.13.1.jar`
- `%USERPROFILE%\.m2\repository\junit\junit\4.13.2\junit-4.13.2.jar`

Hamcrest jar 文件通常在：
- `%USERPROFILE%\.m2\repository\org\hamcrest\hamcrest-core\1.3\hamcrest-core-1.3.jar`

### 步骤 2: 创建输出目录

```bash
mkdir test_output
```

### 步骤 3: 编译 Solution14.java

```bash
javac -d test_output Solution14.java
```

### 步骤 4: 编译测试文件（需要 JUnit）

```bash
javac -d test_output -cp "test_output;JUNIT_JAR路径;HAMCREST_JAR路径" Solution14Test2023112608.java
```

例如：
```bash
javac -d test_output -cp "test_output;C:\Users\YourName\.m2\repository\junit\junit\4.13.1\junit-4.13.1.jar;C:\Users\YourName\.m2\repository\org\hamcrest\hamcrest-core\1.3\hamcrest-core-1.3.jar" Solution14Test2023112608.java
```

### 步骤 5: 运行测试

```bash
java -cp "test_output;JUNIT_JAR路径;HAMCREST_JAR路径" org.junit.runner.JUnitCore Solution14Test2023112608
```

## 方法 3: 在 IntelliJ IDEA 中配置

1. 右键点击 `Solution14Test2023112608.java`
2. 选择 "Run 'Solution14Test2023112608'"
3. 如果 IDE 提示编译错误，可以：
   - 在 Settings → Build → Compiler 中，取消勾选 "Compile independent modules in parallel"
   - 或者使用 "Build → Rebuild Project" 只编译当前文件

## 方法 4: 使用 Maven/Gradle（如果项目支持）

如果项目有构建工具，可以配置只编译特定文件，但这需要修改构建配置。

