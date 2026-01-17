package com.dsaquiz.util;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class DatabaseViewer {
    
    public static void main(String[] args) {
        System.out.println("=== DSA Quiz Database Contents ===\n");
        
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement()) {
            
            // Check Users table
            System.out.println("📊 USERS TABLE:");
            System.out.println("+---------+------------+-------------------------+----------+");
            System.out.println("| ID      | Username   | Email                   | Password |");
            System.out.println("+---------+------------+-------------------------+----------+");
            
            ResultSet rs = stmt.executeQuery("SELECT id, username, email, password FROM users");
            int userCount = 0;
            while (rs.next()) {
                System.out.printf("| %-7d | %-10s | %-23s | %-8s |\n", 
                    rs.getInt("id"),
                    rs.getString("username"),
                    rs.getString("email"),
                    rs.getString("password").substring(0, Math.min(8, rs.getString("password").length())) + "..."
                );
                userCount++;
            }
            System.out.println("+---------+------------+-------------------------+----------+");
            System.out.println("Total Users: " + userCount + "\n");
            
            // Check Topics table
            System.out.println("📚 TOPICS TABLE:");
            System.out.println("+---------+--------------------+--------------------------------------------------+");
            System.out.println("| ID      | Topic Name         | Description                                      |");
            System.out.println("+---------+--------------------+--------------------------------------------------+");
            
            rs = stmt.executeQuery("SELECT id, name, description FROM topics");
            int topicCount = 0;
            while (rs.next()) {
                String desc = rs.getString("description");
                if (desc.length() > 45) desc = desc.substring(0, 45) + "...";
                System.out.printf("| %-7d | %-18s | %-48s |\n", 
                    rs.getInt("id"),
                    rs.getString("name"),
                    desc
                );
                topicCount++;
            }
            System.out.println("+---------+--------------------+--------------------------------------------------+");
            System.out.println("Total Topics: " + topicCount + "\n");
            
            // Check Questions count by topic
            System.out.println("❓ QUESTIONS COUNT BY TOPIC:");
            System.out.println("+---------+--------------------+----------+");
            System.out.println("| Topic   | Topic Name         | Count    |");
            System.out.println("+---------+--------------------+----------+");
            
            rs = stmt.executeQuery(
                "SELECT t.id, t.name, COUNT(q.id) as question_count " +
                "FROM topics t LEFT JOIN questions q ON t.id = q.topic_id " +
                "GROUP BY t.id, t.name ORDER BY t.id"
            );
            int totalQuestions = 0;
            while (rs.next()) {
                int count = rs.getInt("question_count");
                totalQuestions += count;
                System.out.printf("| %-7d | %-18s | %-8d |\n", 
                    rs.getInt("id"),
                    rs.getString("name"),
                    count
                );
            }
            System.out.println("+---------+--------------------+----------+");
            System.out.println("Total Questions: " + totalQuestions + "\n");
            
            // Check Scores table
            System.out.println("🏆 SCORES TABLE:");
            System.out.println("+---------+----------+----------+-------+-------+------------+");
            System.out.println("| ID      | User ID  | Topic ID | Score | Total | Percentage |");
            System.out.println("+---------+----------+----------+-------+-------+------------+");
            
            rs = stmt.executeQuery("SELECT id, user_id, topic_id, score, total_questions, percentage FROM scores ORDER BY completed_at DESC");
            int scoreCount = 0;
            while (rs.next()) {
                System.out.printf("| %-7d | %-8d | %-8d | %-5d | %-5d | %-10.1f |\n", 
                    rs.getInt("id"),
                    rs.getInt("user_id"),
                    rs.getInt("topic_id"),
                    rs.getInt("score"),
                    rs.getInt("total_questions"),
                    rs.getDouble("percentage")
                );
                scoreCount++;
            }
            System.out.println("+---------+----------+----------+-------+-------+------------+");
            System.out.println("Total Score Records: " + scoreCount + "\n");
            
            // Sample questions for first topic
            System.out.println("📝 SAMPLE QUESTIONS (Topic 1 - Arrays):");
            rs = stmt.executeQuery("SELECT question_text, option_a, option_b, option_c, option_d, correct_answer FROM questions WHERE topic_id = 1 LIMIT 3");
            int qNum = 1;
            while (rs.next()) {
                System.out.println("Q" + qNum + ": " + rs.getString("question_text"));
                System.out.println("   a) " + rs.getString("option_a"));
                System.out.println("   b) " + rs.getString("option_b"));
                System.out.println("   c) " + rs.getString("option_c"));
                System.out.println("   d) " + rs.getString("option_d"));
                System.out.println("   Correct: " + rs.getString("correct_answer").toUpperCase());
                System.out.println();
                qNum++;
            }
            
        } catch (SQLException e) {
            System.err.println("Error accessing database: " + e.getMessage());
            e.printStackTrace();
        }
    }
}