#!/bin/bash

echo "=== DSA Quiz Application Setup ==="

echo "1. Setting up MySQL Database..."
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS dsa_quiz_db;"
mysql -u root -p dsa_quiz_db < database/schema.sql

echo "2. Building the application..."
mvn clean package

echo "3. Application built successfully!"
echo "4. Deploy the WAR file (target/dsa-quiz-app.war) to your Tomcat server"
echo "5. Access the application at: http://localhost:8080/dsa-quiz-app"

echo ""
echo "=== Important Notes ==="
echo "- Make sure MySQL is running"
echo "- Update database credentials in DatabaseConnection.java if needed"
echo "- Default MySQL credentials used: root with empty password"
echo ""
echo "Setup complete! 🎉"