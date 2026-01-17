package com.dsaquiz.servlet;

import com.dsaquiz.dao.QuizDAO;
import com.dsaquiz.model.Topic;
import com.dsaquiz.model.Question;
import com.dsaquiz.model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.List;

@WebServlet("/quiz")
public class QuizServlet extends HttpServlet {
    private QuizDAO quizDAO = new QuizDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        System.out.println("QuizServlet doGet - Action: " + action);
        System.out.println("QuizServlet doGet - TopicId: " + request.getParameter("topicId"));
        
        if ("topics".equals(action)) {
            showTopics(request, response);
        } else if ("quiz".equals(action)) {
            try {
                startQuiz(request, response);
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("error.jsp");
            }
        } else if ("scores".equals(action)) {
            showScores(request, response);
        } else {
            System.out.println("QuizServlet - No valid action specified");
            response.sendRedirect("dashboard.jsp");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("submit".equals(action)) {
            submitQuiz(request, response);
        }
    }
    
    private void showTopics(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        List<Topic> topics = quizDAO.getAllTopics();
        request.setAttribute("topics", topics);
        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }
    
    private void startQuiz(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("\n=== START QUIZ DEBUG ===");
        System.out.println("Request URI: " + request.getRequestURI());
        System.out.println("Context Path: " + request.getContextPath());
        System.out.println("Query String: " + request.getQueryString());
        
        String topicIdStr = request.getParameter("topicId");
        System.out.println("Starting quiz for topicId: " + topicIdStr);
        
        if (topicIdStr == null || topicIdStr.trim().isEmpty()) {
            System.out.println("No topicId provided");
            response.sendRedirect("dashboard.jsp");
            return;
        }
        
        try {
            int topicId = Integer.parseInt(topicIdStr);
            System.out.println("Getting questions for topic: " + topicId);
            
            // Check if user is logged in
            HttpSession session = request.getSession();
            if (session.getAttribute("user") == null) {
                System.out.println("User not logged in, redirecting to login page");
                response.sendRedirect("login.jsp");
                return;
            }
            
            List<Question> questions = quizDAO.getQuestionsByTopic(topicId);
            System.out.println("Retrieved " + questions.size() + " questions for topic " + topicId);
            
            if (questions.isEmpty()) {
                System.out.println("No questions available for topic " + topicId);
                response.sendRedirect("dashboard.jsp");
                return;
            }
            
            // Store questions and topic in session
            session.setAttribute("questions", questions);
            session.setAttribute("currentTopicId", topicId);
            
            System.out.println("Successfully set session attributes");
            System.out.println("Questions in session: " + questions.size());
            System.out.println("Redirecting to quiz.jsp");
            System.out.println("=== END QUIZ DEBUG ===\n");
            
            response.sendRedirect("quiz.jsp");
        } catch (NumberFormatException e) {
            System.out.println("Invalid topicId format: " + topicIdStr);
            response.sendRedirect("dashboard.jsp");
        } catch (Exception e) {
            System.out.println("Error starting quiz: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
    
    private void submitQuiz(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        @SuppressWarnings("unchecked")
        List<Question> questions = (List<Question>) session.getAttribute("questions");
        User user = (User) session.getAttribute("user");
        Integer topicId = (Integer) session.getAttribute("currentTopicId");
        
        if (questions == null || user == null || topicId == null) {
            response.sendRedirect("dashboard.jsp");
            return;
        }
        
        int score = 0;
        System.out.println("=== QUIZ SCORING DEBUG ===");
        System.out.println("Total questions in quiz: " + questions.size());
        
        for (int i = 0; i < questions.size(); i++) {
            String userAnswer = request.getParameter("question_" + i);
            String correctAnswer = questions.get(i).getCorrectAnswer();
            
            System.out.println("Question " + (i+1) + ":");
            System.out.println("  User answer: " + userAnswer);
            System.out.println("  Correct answer: " + correctAnswer);
            System.out.println("  Match: " + (userAnswer != null && userAnswer.equals(correctAnswer)));
            
            if (userAnswer != null && userAnswer.equals(correctAnswer)) {
                score++;
            }
        }
        
        System.out.println("Final score: " + score + "/" + questions.size());
        double percentage = (double) score / questions.size() * 100;
        System.out.println("Percentage: " + percentage + "%");
        System.out.println("=========================");
        
        // Save score to database
        quizDAO.saveScore(user.getId(), topicId, score, questions.size());
        
        // Store user answers for results display
        String[] userAnswers = new String[questions.size()];
        for (int i = 0; i < questions.size(); i++) {
            userAnswers[i] = request.getParameter("question_" + i);
        }
        
        // Set results in session
        session.setAttribute("score", score);
        session.setAttribute("totalQuestions", questions.size());
        session.setAttribute("quizQuestions", questions);
        session.setAttribute("userAnswers", userAnswers);
        
        response.sendRedirect("result.jsp");
    }
    
    private void showScores(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        List<QuizDAO.ScoreResult> scores = quizDAO.getUserScores(user.getId());
        request.setAttribute("scores", scores);
        request.getRequestDispatcher("scores.jsp").forward(request, response);
    }
}