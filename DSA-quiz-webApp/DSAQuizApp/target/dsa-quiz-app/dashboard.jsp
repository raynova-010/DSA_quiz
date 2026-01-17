<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dsaquiz.model.User" %>
<%@ page import="com.dsaquiz.model.Topic" %>
<%@ page import="com.dsaquiz.dao.QuizDAO" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    QuizDAO quizDAO = new QuizDAO();
    List<Topic> topics = quizDAO.getAllTopics();
    QuizDAO.UserStats userStats = quizDAO.getUserStats(user.getId());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - DSA Quiz</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <header class="header">
        <nav class="navbar">
            <a href="dashboard.jsp" class="logo">
                <i class="fas fa-code"></i> DSA Quiz
            </a>
            <div class="nav-links">
                <span style="color: white;">Welcome, <%= user.getUsername() %>!</span>
                <a href="quiz?action=scores">
                    <i class="fas fa-chart-bar"></i> My Scores
                </a>
                <a href="auth?action=logout">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </nav>
    </header>
    
    <div class="container">
        <h1 style="color: white; text-align: center; margin-bottom: 2rem;">
            <i class="fas fa-brain"></i> Choose Your DSA Topic
        </h1>
        
        <% if (userStats.getTotalQuizzes() > 0) { %>
        <!-- User Statistics Section -->
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1rem; margin-bottom: 2rem;">
            <div style="background: rgba(255, 255, 255, 0.1); backdrop-filter: blur(10px); padding: 1.5rem; border-radius: 10px; text-align: center; color: white;">
                <div style="font-size: 2rem; font-weight: bold; margin-bottom: 0.5rem;"><%= userStats.getTotalQuizzes() %></div>
                <div style="font-size: 0.9rem; opacity: 0.9;">Quizzes Taken</div>
            </div>
            <div style="background: rgba(255, 255, 255, 0.1); backdrop-filter: blur(10px); padding: 1.5rem; border-radius: 10px; text-align: center; color: white;">
                <div style="font-size: 2rem; font-weight: bold; margin-bottom: 0.5rem;"><%= String.format("%.1f", userStats.getAveragePercentage()) %>%</div>
                <div style="font-size: 0.9rem; opacity: 0.9;">Average Score</div>
            </div>
            <div style="background: rgba(255, 255, 255, 0.1); backdrop-filter: blur(10px); padding: 1.5rem; border-radius: 10px; text-align: center; color: white;">
                <div style="font-size: 2rem; font-weight: bold; margin-bottom: 0.5rem;"><%= String.format("%.0f", userStats.getBestScore()) %>%</div>
                <div style="font-size: 0.9rem; opacity: 0.9;">Best Score</div>
            </div>
        </div>
        <% } %>
        
        <div class="topics-grid">
            <% for (Topic topic : topics) { %>
                <div class="topic-card">
                    <div class="topic-icon">
                        <i class="<%= topic.getIcon() %>"></i>
                    </div>
                    <h3><%= topic.getName() %></h3>
                    <p><%= topic.getDescription() %></p>
                    <div class="topic-stats">
                        <span class="question-count">
                            <i class="fas fa-question-circle"></i> 
                            <%= topic.getQuestionCount() %> Questions Available
                        </span>
                        <% if (topic.getQuestionCount() >= 10) { %>
                            <span class="quiz-info">
                                <i class="fas fa-random"></i> 
                                10 Questions per Quiz
                            </span>
                        <% } else if (topic.getQuestionCount() > 0) { %>
                            <span class="quiz-info" style="color: #ffc107;">
                                <i class="fas fa-exclamation-triangle"></i> 
                                Limited questions (<%= topic.getQuestionCount() %> available)
                            </span>
                        <% } else { %>
                            <span class="quiz-info" style="color: #dc3545;">
                                <i class="fas fa-times-circle"></i> 
                                No questions available
                            </span>
                        <% } %>
                    </div>
                    <% if (topic.getQuestionCount() > 0) { %>
                        <a href="quiz?action=quiz&topicId=<%= topic.getId() %>" class="start-quiz-btn">
                            <i class="fas fa-play"></i> Start Quiz
                        </a>
                    <% } else { %>
                        <button class="start-quiz-btn" style="background: #ccc; cursor: not-allowed;" disabled>
                            <i class="fas fa-lock"></i> Coming Soon
                        </button>
                    <% } %>
                </div>
            <% } %>
        </div>
    </div>
</body>
</html>