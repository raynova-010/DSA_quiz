# DSA Quiz Application - Setup and Run Guide

This guide will help you set up and run the DSA Quiz Application on your local machine.

## Prerequisites

Before you begin, make sure you have the following installed:
- Java 11 or higher
- Apache Maven 3.6 or higher
- MySQL 8.0 or higher
- Apache Tomcat 9 or higher

## Step-by-Step Setup Guide

### 1. Database Setup

1. Start MySQL server if not already running
2. Create the database:
```bash
mysql -u root -p
```
Then in MySQL prompt:
```sql
CREATE DATABASE IF NOT EXISTS dsa_quiz_db;
exit;
```

3. Import the database schema:
```bash
mysql -u root -p dsa_quiz_db < database/schema.sql
```

### 2. Configure Database Connection

1. Open `src/main/java/com/dsaquiz/util/DatabaseConnection.java`
2. Update the database credentials if needed:
```java
private static final String URL = "jdbc:mysql://localhost:3306/dsa_quiz_db";
private static final String USERNAME = "root";
private static final String PASSWORD = "your_password";
```

### 3. Build the Application

1. Navigate to the project directory:
```bash
cd /path/to/DSAQuizApp
```

2. Build the project using Maven:
```bash
cd /Users/rupalibiradar/Downloads/Radha_project/DSAQuizApp && mvn clean package
```
This will create a `dsa-quiz-app.war` file in the `target` directory.

### 4. Deploy to Tomcat

1. Copy the WAR file to Tomcat's webapps directory:
```bash
cp target/dsa-quiz-app.war /path/to/tomcat/webapps/
```

2. Start Tomcat server:
```bash
catalina start
```

### 5. Access the Application

1. Open your web browser
2. Navigate to: `http://localhost:8080/dsa-quiz-app`
3. You should see the DSA Quiz Application login page

## Troubleshooting

### If the application doesn't start:
1. Check Tomcat logs in `logs/catalina.out`
2. Verify MySQL is running: `mysql --version`
3. Check database connectivity
4. Ensure port 8080 is not in use by another application

### Common Issues:
- Database connection error: Verify MySQL credentials and database existence
- Tomcat deployment issues: Check Tomcat permissions and logs
- Build failures: Ensure Maven and Java are properly installed

## Quick Commands Reference

```bash
# Check installations
java -version
mvn -v
mysql --version
catalina version

# Database operations
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS dsa_quiz_db;"
mysql -u root -p dsa_quiz_db < database/schema.sql

# Build and deploy
mvn clean package
cp target/dsa-quiz-app.war /path/to/tomcat/webapps/
catalina start

# Stop Tomcat (if needed)
catalina stop
```

To check users logged in the site:
-"mysql -u root -p dsa_quiz_db -e "SELECT id, username, email, created_at FROM users;"