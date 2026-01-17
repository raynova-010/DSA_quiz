# DSA Quiz Application

A simple Java Web Application for Data Structures and Algorithms (DSA) quizzes using Servlets, JSP, JDBC, and MySQL.

## Features

- **User Authentication**: Login and Registration system
- **Topic Selection**: Choose from various DSA topics (Arrays, Linked Lists, Stacks & Queues, Trees, Graphs, etc.)
- **Interactive Quizzes**: Multiple-choice questions with real-time validation
- **Score Tracking**: View quiz results and percentage scores
- **Responsive Design**: Clean UI that works on desktop and mobile

## Technology Stack

- **Backend**: Java Servlets
- **Frontend**: JSP with HTML/CSS/JavaScript
- **Database**: MySQL with JDBC
- **Server**: Apache Tomcat
- **Build Tool**: Maven

## Project Structure

```
DSAQuizApp/
├── src/main/java/com/dsaquiz/
│   ├── model/           # Data models (User, Topic, Question)
│   ├── dao/             # Database access objects
│   ├── servlet/         # Servlet controllers
│   └── util/            # Utility classes (Database connection)
├── src/main/webapp/
│   ├── WEB-INF/         # Web configuration
│   ├── css/             # Stylesheets
│   ├── *.jsp            # JSP pages
└── database/            # SQL schema
```

## Setup Instructions

### 1. Prerequisites

- Java 11 or higher
- Apache Tomcat 9 or higher
- MySQL 8.0 or higher
- Maven 3.6 or higher

### 2. Database Setup

1. Install MySQL and start the service
2. Create a database named `dsa_quiz_db`
3. Execute the SQL script from `database/schema.sql`:

```bash
mysql -u root -p < database/schema.sql
```

### 3. Configuration

Update database credentials in `DatabaseConnection.java`:

```java
private static final String URL = "jdbc:mysql://localhost:3306/dsa_quiz_db";
private static final String USERNAME = "your_username";
private static final String PASSWORD = "your_password";
```

### 4. Build and Deploy

1. **Build the project**:
```bash
mvn clean package
```

2. **Deploy to Tomcat**:
   - Copy the generated `dsa-quiz-app.war` file from `target/` directory
   - Place it in Tomcat's `webapps/` directory
   - Start Tomcat server

3. **Access the application**:
   - Open browser and go to: `http://localhost:8080/dsa-quiz-app`

## Usage

1. **Registration**: Create a new account with username, email, and password
2. **Login**: Sign in with your credentials
3. **Dashboard**: Choose from available DSA topics
4. **Take Quiz**: Answer multiple-choice questions
5. **View Results**: See your score and percentage

## Database Schema

### Tables:
- **users**: Store user authentication information
- **topics**: DSA topic categories
- **questions**: Quiz questions with multiple choice options
- **scores**: User quiz results and scores

## Sample Data

The application comes pre-loaded with:
- 8 DSA topics (Arrays, Linked Lists, Stacks & Queues, Trees, Graphs, Sorting, Searching, Dynamic Programming)
- Sample questions for each topic
- Multiple difficulty levels (easy, medium, hard)

## API Endpoints

- `POST /auth?action=login` - User login
- `POST /auth?action=register` - User registration
- `GET /auth?action=logout` - User logout
- `GET /quiz?action=quiz&topicId={id}` - Start quiz for topic
- `POST /quiz?action=submit` - Submit quiz answers

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is open source and available under the MIT License.