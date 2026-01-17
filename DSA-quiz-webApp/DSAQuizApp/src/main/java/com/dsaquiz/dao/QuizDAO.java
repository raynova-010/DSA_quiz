package com.dsaquiz.dao;

import com.dsaquiz.model.Topic;
import com.dsaquiz.model.Question;
import com.dsaquiz.util.DatabaseConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class QuizDAO {
    
    public List<Topic> getAllTopics() {
        List<Topic> topics = new ArrayList<>();
        String sql = "SELECT t.*, COUNT(q.id) as question_count " +
                    "FROM topics t LEFT JOIN questions q ON t.id = q.topic_id " +
                    "GROUP BY t.id, t.name, t.description, t.icon " +
                    "ORDER BY t.name";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Topic topic = new Topic();
                topic.setId(rs.getInt("id"));
                topic.setName(rs.getString("name"));
                topic.setDescription(rs.getString("description"));
                topic.setIcon(rs.getString("icon"));
                topic.setQuestionCount(rs.getInt("question_count"));
                topics.add(topic);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return topics;
    }
    
    public int getQuestionCountByTopic(int topicId) {
        String sql = "SELECT COUNT(*) FROM questions WHERE topic_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, topicId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    public List<Question> getQuestionsByTopic(int topicId) {
        List<Question> questions = new ArrayList<>();
        
        // First, get the count of available questions
        int availableQuestions = getQuestionCountByTopic(topicId);
        int questionLimit = Math.min(10, availableQuestions); // Take maximum 10 or all available
        
        String sql = "SELECT * FROM questions WHERE topic_id = ? ORDER BY RAND() LIMIT " + questionLimit;
        
        System.out.println("=== QUIZ GENERATION DEBUG ===");
        System.out.println("Topic ID: " + topicId);
        System.out.println("Available questions: " + availableQuestions);
        System.out.println("Question limit: " + questionLimit);
        System.out.println("SQL: " + sql);
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, topicId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Question question = new Question();
                question.setId(rs.getInt("id"));
                question.setTopicId(rs.getInt("topic_id"));
                question.setQuestionText(rs.getString("question_text"));
                question.setOptionA(rs.getString("option_a"));
                question.setOptionB(rs.getString("option_b"));
                question.setOptionC(rs.getString("option_c"));
                question.setOptionD(rs.getString("option_d"));
                question.setCorrectAnswer(rs.getString("correct_answer"));
                question.setDifficulty(rs.getString("difficulty"));
                questions.add(question);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        System.out.println("Generated questions: " + questions.size());
        for (int i = 0; i < questions.size(); i++) {
            Question q = questions.get(i);
            System.out.println("Q" + (i+1) + ": " + q.getQuestionText() + " (Correct: " + q.getCorrectAnswer() + ")");
        }
        System.out.println("=============================");
        
        return questions;
    }
    
    public boolean saveScore(int userId, int topicId, int score, int totalQuestions) {
        String sql = "INSERT INTO scores (user_id, topic_id, score, total_questions, percentage) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            double percentage = (double) score / totalQuestions * 100;
            
            stmt.setInt(1, userId);
            stmt.setInt(2, topicId);
            stmt.setInt(3, score);
            stmt.setInt(4, totalQuestions);
            stmt.setDouble(5, percentage);
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public List<ScoreResult> getUserScores(int userId) {
        List<ScoreResult> scores = new ArrayList<>();
        String sql = "SELECT s.*, t.name as topic_name FROM scores s " +
                    "JOIN topics t ON s.topic_id = t.id " +
                    "WHERE s.user_id = ? ORDER BY s.completed_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                ScoreResult scoreResult = new ScoreResult();
                scoreResult.setId(rs.getInt("id"));
                scoreResult.setTopicId(rs.getInt("topic_id"));
                scoreResult.setTopicName(rs.getString("topic_name"));
                scoreResult.setScore(rs.getInt("score"));
                scoreResult.setTotalQuestions(rs.getInt("total_questions"));
                scoreResult.setPercentage(rs.getDouble("percentage"));
                scoreResult.setCompletedAt(rs.getTimestamp("completed_at"));
                scores.add(scoreResult);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return scores;
    }
    
    public UserStats getUserStats(int userId) {
        UserStats stats = new UserStats();
        
        // Get total quizzes taken
        String totalQuery = "SELECT COUNT(*) as total FROM scores WHERE user_id = ?";
        
        // Get average percentage
        String avgQuery = "SELECT AVG(percentage) as avg_percentage FROM scores WHERE user_id = ?";
        
        // Get best score
        String bestQuery = "SELECT MAX(percentage) as best_score FROM scores WHERE user_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection()) {
            // Total quizzes
            try (PreparedStatement stmt = conn.prepareStatement(totalQuery)) {
                stmt.setInt(1, userId);
                ResultSet rs = stmt.executeQuery();
                if (rs.next()) {
                    stats.setTotalQuizzes(rs.getInt("total"));
                }
            }
            
            // Average percentage
            try (PreparedStatement stmt = conn.prepareStatement(avgQuery)) {
                stmt.setInt(1, userId);
                ResultSet rs = stmt.executeQuery();
                if (rs.next()) {
                    stats.setAveragePercentage(rs.getDouble("avg_percentage"));
                }
            }
            
            // Best score
            try (PreparedStatement stmt = conn.prepareStatement(bestQuery)) {
                stmt.setInt(1, userId);
                ResultSet rs = stmt.executeQuery();
                if (rs.next()) {
                    stats.setBestScore(rs.getDouble("best_score"));
                }
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return stats;
    }
    
    public List<LeaderboardEntry> getTopScores(int limit) {
        List<LeaderboardEntry> leaderboard = new ArrayList<>();
        String sql = "SELECT u.username, t.name as topic_name, s.score, s.total_questions, s.percentage, s.completed_at " +
                    "FROM scores s " +
                    "JOIN users u ON s.user_id = u.id " +
                    "JOIN topics t ON s.topic_id = t.id " +
                    "ORDER BY s.percentage DESC, s.completed_at ASC LIMIT ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, limit);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                LeaderboardEntry entry = new LeaderboardEntry();
                entry.setUsername(rs.getString("username"));
                entry.setTopicName(rs.getString("topic_name"));
                entry.setScore(rs.getInt("score"));
                entry.setTotalQuestions(rs.getInt("total_questions"));
                entry.setPercentage(rs.getDouble("percentage"));
                entry.setCompletedAt(rs.getTimestamp("completed_at"));
                leaderboard.add(entry);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return leaderboard;
    }
    
    // Inner class for leaderboard entries
    public static class LeaderboardEntry {
        private String username;
        private String topicName;
        private int score;
        private int totalQuestions;
        private double percentage;
        private java.sql.Timestamp completedAt;
        
        public String getUsername() { return username; }
        public void setUsername(String username) { this.username = username; }
        
        public String getTopicName() { return topicName; }
        public void setTopicName(String topicName) { this.topicName = topicName; }
        
        public int getScore() { return score; }
        public void setScore(int score) { this.score = score; }
        
        public int getTotalQuestions() { return totalQuestions; }
        public void setTotalQuestions(int totalQuestions) { this.totalQuestions = totalQuestions; }
        
        public double getPercentage() { return percentage; }
        public void setPercentage(double percentage) { this.percentage = percentage; }
        
        public java.sql.Timestamp getCompletedAt() { return completedAt; }
        public void setCompletedAt(java.sql.Timestamp completedAt) { this.completedAt = completedAt; }
    }
    
    // Inner class for user statistics
    public static class UserStats {
        private int totalQuizzes;
        private double averagePercentage;
        private double bestScore;
        
        public int getTotalQuizzes() { return totalQuizzes; }
        public void setTotalQuizzes(int totalQuizzes) { this.totalQuizzes = totalQuizzes; }
        
        public double getAveragePercentage() { return averagePercentage; }
        public void setAveragePercentage(double averagePercentage) { this.averagePercentage = averagePercentage; }
        
        public double getBestScore() { return bestScore; }
        public void setBestScore(double bestScore) { this.bestScore = bestScore; }
    }
    
    // Inner class for score results
    public static class ScoreResult {
        private int id;
        private int topicId;
        private String topicName;
        private int score;
        private int totalQuestions;
        private double percentage;
        private java.sql.Timestamp completedAt;
        
        // Getters and setters
        public int getId() { return id; }
        public void setId(int id) { this.id = id; }
        
        public int getTopicId() { return topicId; }
        public void setTopicId(int topicId) { this.topicId = topicId; }
        
        public String getTopicName() { return topicName; }
        public void setTopicName(String topicName) { this.topicName = topicName; }
        
        public int getScore() { return score; }
        public void setScore(int score) { this.score = score; }
        
        public int getTotalQuestions() { return totalQuestions; }
        public void setTotalQuestions(int totalQuestions) { this.totalQuestions = totalQuestions; }
        
        public double getPercentage() { return percentage; }
        public void setPercentage(double percentage) { this.percentage = percentage; }
        
        public java.sql.Timestamp getCompletedAt() { return completedAt; }
        public void setCompletedAt(java.sql.Timestamp completedAt) { this.completedAt = completedAt; }
    }
}