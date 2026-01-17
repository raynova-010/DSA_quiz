<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dsaquiz.model.User" %>
<%@ page import="com.dsaquiz.dao.QuizDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    @SuppressWarnings("unchecked")
    List<QuizDAO.ScoreResult> scores = (List<QuizDAO.ScoreResult>) request.getAttribute("scores");
    
    SimpleDateFormat dateFormat = new SimpleDateFormat("MMM dd, yyyy 'at' hh:mm a");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Scores - DSA Quiz</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        .scores-container {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            padding: 2rem;
            backdrop-filter: blur(10px);
            margin: 2rem 0;
        }
        
        .scores-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 2rem;
        }
        
        .scores-table th,
        .scores-table td {
            padding: 1rem;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        
        .scores-table th {
            background: #f8f9fa;
            font-weight: 600;
            color: #333;
        }
        
        .scores-table tr:hover {
            background: rgba(102, 126, 234, 0.05);
        }
        
        .percentage {
            font-weight: 600;
            padding: 0.25rem 0.5rem;
            border-radius: 4px;
            color: white;
        }
        
        .excellent { background: #28a745; }
        .good { background: #ffc107; color: #333; }
        .average { background: #fd7e14; }
        .poor { background: #dc3545; }
        
        .no-scores {
            text-align: center;
            padding: 3rem;
            color: #666;
        }
        
        .stats-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin-bottom: 2rem;
        }
        
        .stat-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 1.5rem;
            border-radius: 10px;
            text-align: center;
        }
        
        .stat-number {
            font-size: 2rem;
            font-weight: bold;
            margin-bottom: 0.5rem;
        }
        
        .stat-label {
            font-size: 0.9rem;
            opacity: 0.9;
        }
    </style>
</head>
<body>
    <header class="header">
        <nav class="navbar">
            <a href="dashboard.jsp" class="logo">
                <i class="fas fa-code"></i> DSA Quiz
            </a>
            <div class="nav-links">
                <span style="color: white;">Welcome, <%= user.getUsername() %>!</span>
                <a href="dashboard.jsp">
                    <i class="fas fa-home"></i> Dashboard
                </a>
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
        <div class="scores-container">
            <h1><i class="fas fa-trophy"></i> My Quiz Scores</h1>
            
            <% if (scores != null && !scores.isEmpty()) { 
                // Calculate statistics
                int totalQuizzes = scores.size();
                double totalPercentage = 0;
                int bestScore = 0;
                
                for (QuizDAO.ScoreResult score : scores) {
                    totalPercentage += score.getPercentage();
                    if (score.getPercentage() > bestScore) {
                        bestScore = (int) score.getPercentage();
                    }
                }
                
                double averagePercentage = totalPercentage / totalQuizzes;
            %>
            
            <div class="stats-cards">
                <div class="stat-card">
                    <div class="stat-number"><%= totalQuizzes %></div>
                    <div class="stat-label">Total Quizzes</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number"><%= String.format("%.1f", averagePercentage) %>%</div>
                    <div class="stat-label">Average Score</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number"><%= bestScore %>%</div>
                    <div class="stat-label">Best Score</div>
                </div>
            </div>
            
            <table class="scores-table">
                <thead>
                    <tr>
                        <th>Topic</th>
                        <th>Score</th>
                        <th>Percentage</th>
                        <th>Date</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (QuizDAO.ScoreResult score : scores) { 
                        String percentageClass = "";
                        if (score.getPercentage() >= 80) percentageClass = "excellent";
                        else if (score.getPercentage() >= 60) percentageClass = "good";
                        else if (score.getPercentage() >= 40) percentageClass = "average";
                        else percentageClass = "poor";
                    %>
                    <tr>
                        <td><strong><%= score.getTopicName() %></strong></td>
                        <td><%= score.getScore() %>/<%= score.getTotalQuestions() %></td>
                        <td>
                            <span class="percentage <%= percentageClass %>">
                                <%= String.format("%.1f", score.getPercentage()) %>%
                            </span>
                        </td>
                        <td><%= dateFormat.format(score.getCompletedAt()) %></td>
                        <td>
                            <a href="quiz?action=quiz&topicId=<%= score.getTopicId() %>" 
                               style="color: #667eea; text-decoration: none;">
                                <i class="fas fa-redo"></i> Retake
                            </a>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            
            <% } else { %>
            <div class="no-scores">
                <i class="fas fa-chart-bar" style="font-size: 4rem; color: #ddd; margin-bottom: 1rem;"></i>
                <h3>No Quiz Scores Yet</h3>
                <p>Take your first quiz to see your scores here!</p>
                <a href="dashboard.jsp" class="btn" style="width: auto; padding: 0.75rem 2rem; margin-top: 1rem; display: inline-block;">
                    <i class="fas fa-play"></i> Start Your First Quiz
                </a>
            </div>
            <% } %>
            
            <div style="text-align: center; margin-top: 2rem;">
                <a href="dashboard.jsp" class="btn" style="width: auto; padding: 0.75rem 2rem;">
                    <i class="fas fa-home"></i> Back to Dashboard
                </a>
            </div>
        </div>
    </div>
</body>
</html>