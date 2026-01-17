<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dsaquiz.model.User" %>
<%@ page import="com.dsaquiz.model.Question" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    Integer score = (Integer) session.getAttribute("score");
    Integer totalQuestions = (Integer) session.getAttribute("totalQuestions");
    
    @SuppressWarnings("unchecked")
    List<Question> quizQuestions = (List<Question>) session.getAttribute("quizQuestions");
    String[] userAnswers = (String[]) session.getAttribute("userAnswers");
    
    if (score == null || totalQuestions == null) {
        response.sendRedirect("dashboard.jsp");
        return;
    }
    
    double percentage = (double) score / totalQuestions * 100;
    String resultMessage = "";
    String resultColor = "";
    
    if (percentage >= 80) {
        resultMessage = "Excellent! You have a great understanding of this topic.";
        resultColor = "#28a745";
    } else if (percentage >= 60) {
        resultMessage = "Good job! You're on the right track.";
        resultColor = "#ffc107";
    } else if (percentage >= 40) {
        resultMessage = "Not bad, but there's room for improvement.";
        resultColor = "#fd7e14";
    } else {
        resultMessage = "Keep practicing! Review the concepts and try again.";
        resultColor = "#dc3545";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quiz Result - DSA Quiz</title>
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
                <a href="dashboard.jsp">
                    <i class="fas fa-home"></i> Dashboard
                </a>
            </div>
        </nav>
    </header>
    
    <div class="container">
        <div class="result-container">
            <h1><i class="fas fa-trophy"></i> Quiz Completed!</h1>
            
            <div class="score-display">
                <%= score %>/<%= totalQuestions %>
            </div>
            
            <div class="percentage" style="color: <%= resultColor %>;">
                <%= String.format("%.1f", percentage) %>%
            </div>
            
            <div class="score-message" style="color: <%= resultColor %>;">
                <%= resultMessage %>
            </div>
            
            <div style="display: flex; gap: 1rem; justify-content: center; flex-wrap: wrap;">
                <a href="dashboard.jsp" class="btn" style="width: auto; padding: 0.75rem 2rem;">
                    <i class="fas fa-home"></i> Back to Dashboard
                </a>
                <a href="quiz?action=scores" class="btn" style="width: auto; padding: 0.75rem 2rem; background: #667eea;">
                    <i class="fas fa-chart-bar"></i> View All Scores
                </a>
                <a href="quiz?action=quiz&topicId=<%= session.getAttribute("currentTopicId") %>" 
                   class="btn" style="width: auto; padding: 0.75rem 2rem; background: #28a745;">
                    <i class="fas fa-redo"></i> Retake Quiz
                </a>
            </div>
        </div>
        
        <% if (quizQuestions != null && userAnswers != null && quizQuestions.size() > 0) { %>
        <div class="card" style="margin-top: 2rem;">
            <h2 style="text-align: center; color: #333; margin-bottom: 2rem;">
                <i class="fas fa-list-ul"></i> Answer Review
            </h2>
            
            <% for (int i = 0; i < quizQuestions.size(); i++) { %>
                <% Question question = quizQuestions.get(i); %>
                <% String userAnswer = (i < userAnswers.length) ? userAnswers[i] : null; %>
                <% boolean isCorrect = userAnswer != null && userAnswer.equals(question.getCorrectAnswer()); %>
                
                <div style="border: 2px solid <%= isCorrect ? "#28a745" : "#dc3545" %>; border-radius: 8px; margin-bottom: 1.5rem; padding: 1.5rem; background: <%= isCorrect ? "#f8fff9" : "#fff8f8" %>;">
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem;">
                        <span style="font-weight: bold; color: #333;">Question <%= i + 1 %></span>
                        <span style="font-size: 1.5rem;">
                            <% if (isCorrect) { %>
                                <i class="fas fa-check-circle" style="color: #28a745;"></i>
                            <% } else { %>
                                <i class="fas fa-times-circle" style="color: #dc3545;"></i>
                            <% } %>
                        </span>
                    </div>
                    
                    <div style="margin-bottom: 1rem; font-size: 1.1rem; line-height: 1.5;">
                        <%= question.getQuestionText() %>
                    </div>
                    
                    <div style="background: white; padding: 1rem; border-radius: 6px; border-left: 4px solid <%= isCorrect ? "#28a745" : "#dc3545" %>;">
                        <div style="margin-bottom: 0.5rem;">
                            <strong>Your Answer:</strong>
                            <span style="color: <%= isCorrect ? "#28a745" : "#dc3545" %>; font-weight: bold; margin-left: 0.5rem;">
                                <%= userAnswer != null ? userAnswer : "Not answered" %>
                            </span>
                        </div>
                        
                        <% if (!isCorrect) { %>
                        <div>
                            <strong>Correct Answer:</strong>
                            <span style="color: #28a745; font-weight: bold; margin-left: 0.5rem;">
                                <%= question.getCorrectAnswer() %>
                            </span>
                        </div>
                        <% } %>
                    </div>
                </div>
            <% } %>
        </div>
        <% } %>
    </div>
</body>
</html>