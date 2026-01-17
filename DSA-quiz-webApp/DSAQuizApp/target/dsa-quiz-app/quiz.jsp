<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dsaquiz.model.User" %>
<%@ page import="com.dsaquiz.model.Question" %>
<%@ page import="java.util.List" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    @SuppressWarnings("unchecked")
    List<Question> questions = (List<Question>) session.getAttribute("questions");
    if (questions == null || questions.isEmpty()) {
        response.sendRedirect("dashboard.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quiz - DSA Quiz</title>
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
        <div class="quiz-container">
            <h1><i class="fas fa-question-circle"></i> DSA Quiz</h1>
            <p style="margin-bottom: 2rem; color: #666;">
                Answer all questions and click submit to see your results.
            </p>
            
            <form action="quiz" method="post" id="quizForm">
                <% for (int i = 0; i < questions.size(); i++) { 
                    Question question = questions.get(i);
                %>
                    <div class="question-card">
                        <div class="question-text">
                            <%= (i + 1) %>. <%= question.getQuestionText() %>
                        </div>
                        <div class="options">
                            <div class="option">
                                <input type="radio" id="q<%= i %>_a" name="question_<%= i %>" value="a">
                                <label for="q<%= i %>_a">A) <%= question.getOptionA() %></label>
                            </div>
                            <div class="option">
                                <input type="radio" id="q<%= i %>_b" name="question_<%= i %>" value="b">
                                <label for="q<%= i %>_b">B) <%= question.getOptionB() %></label>
                            </div>
                            <div class="option">
                                <input type="radio" id="q<%= i %>_c" name="question_<%= i %>" value="c">
                                <label for="q<%= i %>_c">C) <%= question.getOptionC() %></label>
                            </div>
                            <div class="option">
                                <input type="radio" id="q<%= i %>_d" name="question_<%= i %>" value="d">
                                <label for="q<%= i %>_d">D) <%= question.getOptionD() %></label>
                            </div>
                        </div>
                    </div>
                <% } %>
                
                <input type="hidden" name="action" value="submit">
                <div style="text-align: center; margin-top: 2rem; display: flex; gap: 1rem; justify-content: center; flex-wrap: wrap;">
                    <button type="button" onclick="checkAnswers()" class="btn" style="width: auto; padding: 0.75rem 2rem; background: #ffc107; color: #333;">
                        <i class="fas fa-check"></i> Check Progress
                    </button>
                    <button type="submit" class="btn" style="width: auto; padding: 1rem 3rem;">
                        <i class="fas fa-paper-plane"></i> Submit Quiz
                    </button>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        // Store total questions as a global variable
        var TOTAL_QUESTIONS = <%= questions.size() %>;
        
        // Wait for DOM to be fully loaded
        document.addEventListener('DOMContentLoaded', function() {
            console.log('DOM loaded, total questions:', TOTAL_QUESTIONS);
            
            // Add event listeners to all radio buttons for styling
            const radioButtons = document.querySelectorAll('input[type="radio"]');
            console.log('Found radio buttons:', radioButtons.length);
            
            radioButtons.forEach(function(radio) {
                radio.addEventListener('change', function() {
                    console.log('Radio changed:', this.name, this.value);
                    
                    // Remove selected styling from all options in this question group
                    const questionName = this.name;
                    const allOptionsInGroup = document.querySelectorAll('input[name="' + questionName + '"]');
                    
                    allOptionsInGroup.forEach(function(input) {
                        const optionDiv = input.closest('.option');
                        const label = input.nextElementSibling;
                        
                        if (optionDiv) optionDiv.classList.remove('selected');
                        if (label) {
                            label.style.fontWeight = 'normal';
                            label.style.color = '#333';
                        }
                    });
                    
                    // Add selected styling to the chosen option
                    const selectedOptionDiv = this.closest('.option');
                    const selectedLabel = this.nextElementSibling;
                    
                    if (selectedOptionDiv) selectedOptionDiv.classList.add('selected');
                    if (selectedLabel) {
                        selectedLabel.style.fontWeight = '600';
                        selectedLabel.style.color = '#667eea';
                    }
                });
            });
            
            // Form submission validation with better error handling
            const form = document.getElementById('quizForm');
            if (form) {
                form.addEventListener('submit', function(e) {
                    console.log('Form submission attempted');
                    
                    let answered = 0;
                    let unansweredQuestions = [];
                    
                    // Check each question
                    for (let i = 0; i < TOTAL_QUESTIONS; i++) {
                        const selector = 'input[name="question_' + i + '"]:checked';
                        const checkedInput = document.querySelector(selector);
                            console.log('Question ' + i + ': selector=' + selector + ', found=' + !!checkedInput);
                        
                        if (checkedInput) {
                            answered++;
                            console.log('Question ' + i + ' answered with: ' + checkedInput.value);
                        } else {
                            unansweredQuestions.push(i + 1);
                        }
                    }
                    
                    console.log('Final count - Answered: ' + answered + ' out of ' + TOTAL_QUESTIONS);
                    console.log('Unanswered questions:', unansweredQuestions);
                    
                    if (answered < TOTAL_QUESTIONS) {
                        e.preventDefault();
                        var alertMessage = 'Please answer all questions. You have answered ' + answered + ' out of ' + TOTAL_QUESTIONS + ' questions.\\n';
                        alertMessage += 'Unanswered questions: ' + unansweredQuestions.join(', ');
                        alert(alertMessage);
                        return false;
                    }
                    
                    // Confirm submission
                    const confirmSubmit = confirm('Are you sure you want to submit the quiz? You cannot change your answers after submission.');
                    if (!confirmSubmit) {
                        e.preventDefault();
                        return false;
                    }
                    
                    console.log('Form submission allowed');
                    return true;
                });
            } else {
                console.error('Quiz form not found!');
            }
        });
        
        // Function to check current progress
        function checkAnswers() {
            console.log('Manual check triggered');
            let answered = 0;
            let unansweredQuestions = [];
            let details = [];
            
            for (let i = 0; i < TOTAL_QUESTIONS; i++) {
                const selector = 'input[name="question_' + i + '"]:checked';
                const checkedInput = document.querySelector(selector);
                
                if (checkedInput) {
                    answered++;
                    details.push('Question ' + (i+1) + ': ' + checkedInput.value);
                } else {
                    unansweredQuestions.push(i + 1);
                    details.push('Question ' + (i+1) + ': NOT ANSWERED');
                }
            }
            
            console.log('Check results:', details);
            
            if (answered === TOTAL_QUESTIONS) {
                alert('Great! You have answered all ' + TOTAL_QUESTIONS + ' questions. You can now submit the quiz.');
            } else {
                var message = 'You have answered ' + answered + ' out of ' + TOTAL_QUESTIONS + ' questions.\\n';
                message += 'Please answer questions: ' + unansweredQuestions.join(', ') + '\\n\\n';
                message += 'Details:\\n' + details.join('\\n');
                alert(message);
            }
        }
    </script>
</body>
</html>