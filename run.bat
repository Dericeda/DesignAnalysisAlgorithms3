@echo off
echo ==========================================
echo MST Project - Build and Run Script
echo ==========================================

REM Create output directories
if not exist out\src mkdir out\src
if not exist out\tests mkdir out\tests

REM Compile source files
echo Compiling source files...
javac -d out\src src\*.java
if errorlevel 1 (
    echo Error: Source compilation failed!
    exit /b 1
)
echo [OK] Source files compiled successfully

REM Download JUnit if not exists
set JUNIT_JAR=junit-platform-console-standalone-1.9.3.jar
if not exist %JUNIT_JAR% (
    echo Downloading JUnit 5...
    curl -O https://repo1.maven.org/maven2/org/junit/platform/junit-platform-console-standalone/1.9.3/%JUNIT_JAR%
    if errorlevel 1 (
        echo Error: Failed to download JUnit!
        echo Please download JUnit manually from:
        echo https://repo1.maven.org/maven2/org/junit/platform/junit-platform-console-standalone/1.9.3/junit-platform-console-standalone-1.9.3.jar
        exit /b 1
    )
    echo [OK] JUnit downloaded successfully
)

REM Compile test files
echo Compiling test files...
javac -cp "out\src;%JUNIT_JAR%" -d out\tests tests\*.java
if errorlevel 1 (
    echo Error: Test compilation failed!
    exit /b 1
)
echo [OK] Test files compiled successfully

REM Run main program
echo.
echo ==========================================
echo Running Main Program
echo ==========================================
java -cp out\src MSTSolver data\input.json data\output_results.json

REM Run tests
echo.
echo ==========================================
echo Running JUnit Tests
echo ==========================================
java -jar %JUNIT_JAR% --class-path out\tests;out\src --scan-class-path

echo.
echo ==========================================
echo Build and test completed!
echo ==========================================
pause
