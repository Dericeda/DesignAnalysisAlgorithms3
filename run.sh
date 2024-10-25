#!/bin/bash

echo "=========================================="
echo "MST Project - Build and Run Script"
echo "=========================================="

# Create output directories
mkdir -p out/src
mkdir -p out/tests

# Compile source files
echo "Compiling source files..."
javac -d out/src src/*.java
if [ $? -ne 0 ]; then
    echo "Error: Source compilation failed!"
    exit 1
fi
echo "✓ Source files compiled successfully"

# Download JUnit if not exists
JUNIT_JAR="junit-platform-console-standalone-1.9.3.jar"
if [ ! -f "$JUNIT_JAR" ]; then
    echo "Downloading JUnit 5..."
    wget https://repo1.maven.org/maven2/org/junit/platform/junit-platform-console-standalone/1.9.3/$JUNIT_JAR
    if [ $? -ne 0 ]; then
        echo "Error: Failed to download JUnit!"
        exit 1
    fi
    echo "✓ JUnit downloaded successfully"
fi

# Compile test files
echo "Compiling test files..."
javac -cp "out/src:$JUNIT_JAR" -d out/tests tests/*.java
if [ $? -ne 0 ]; then
    echo "Error: Test compilation failed!"
    exit 1
fi
echo "✓ Test files compiled successfully"

# Run main program
echo ""
echo "=========================================="
echo "Running Main Program"
echo "=========================================="
java -cp out/src MSTSolver data/input.json data/output_results.json

# Run tests
echo ""
echo "=========================================="
echo "Running JUnit Tests"
echo "=========================================="
java -jar $JUNIT_JAR --class-path out/tests:out/src --scan-class-path

echo ""
echo "=========================================="
echo "Build and test completed!"
echo "=========================================="
