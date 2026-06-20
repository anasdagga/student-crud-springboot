#!/bin/bash
# Run script for the Student CRUD Spring Boot application (Linux / macOS)
# Usage: ./run.sh

echo "================================================"
echo " Starting Student CRUD - Spring Boot Application"
echo "================================================"

# Make sure we run from the project root (where pom.xml is located)
cd "$(dirname "$0")"

if ! command -v mvn &> /dev/null
then
    echo "ERROR: Maven (mvn) is not installed or not in PATH."
    echo "Please install Maven, or open the project in an IDE (IntelliJ/NetBeans/Eclipse)"
    echo "and run the StudentCrudApplication.java file directly."
    exit 1
fi

mvn spring-boot:run

echo "================================================"
echo " Application stopped."
echo "================================================"
