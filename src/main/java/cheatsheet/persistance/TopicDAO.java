
package cheatsheet.persistance;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import cheatsheet.models.Topic;

public class TopicDAO {
    private Connection conn;
    
    public TopicDAO(Connection conn) {
        this.conn = conn;
    }
    
    // CREATE - Add new topic
    public boolean addTopic(Topic topic) throws SQLException {
        String sql = "INSERT INTO topic (title, description, user_userID) VALUES (?, ?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setString(1, topic.getTitle());
            stmt.setString(2, topic.getDescription());
            stmt.setInt(3, topic.getUserUserId());
            
            int affectedRows = stmt.executeUpdate();
            
            if (affectedRows > 0) {
                try (ResultSet rs = stmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        topic.setTopicId(rs.getInt(1));
                    }
                }
                return true;
            }
            return false;
        }
    }
    
    // READ - Get all topics with user names
    public List<Topic> getAllTopics() throws SQLException {
        List<Topic> topics = new ArrayList<>();
        String sql = "SELECT t.*, u.name as userName FROM topic t " +
                     "LEFT JOIN user u ON t.user_userID = u.userID " +
                     "ORDER BY t.topicId DESC";
        
        try (Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Topic topic = new Topic();
                topic.setTopicId(rs.getInt("topicId"));
                topic.setTitle(rs.getString("title"));
                topic.setDescription(rs.getString("description"));
                topic.setUserUserId(rs.getInt("user_userID"));
                topic.setUserName(rs.getString("userName"));
                topics.add(topic);
            }
        }
        return topics;
    }
    
    // READ - Get single topic by ID
    public Topic getTopicById(int topicId) throws SQLException {
        String sql = "SELECT * FROM topic WHERE topicId = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, topicId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Topic topic = new Topic();
                    topic.setTopicId(rs.getInt("topicId"));
                    topic.setTitle(rs.getString("title"));
                    topic.setDescription(rs.getString("description"));
                    topic.setUserUserId(rs.getInt("user_userID"));
                    return topic;
                }
            }
        }
        return null;
    }
    
    // UPDATE - Update topic
    public boolean updateTopic(Topic topic) throws SQLException {
        String sql = "UPDATE topic SET title = ?, description = ? WHERE topicId = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, topic.getTitle());
            stmt.setString(2, topic.getDescription());
            stmt.setInt(3, topic.getTopicId());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    // DELETE - Delete topic
    public boolean deleteTopic(int topicId) throws SQLException {
        String sql = "DELETE FROM topic WHERE topicId = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, topicId);
            return stmt.executeUpdate() > 0;
        }
    }
    
    // Get topics by user ID
    public List<Topic> getTopicsByUserId(int userId) throws SQLException {
        List<Topic> topics = new ArrayList<>();
        String sql = "SELECT * FROM topic WHERE user_userID = ? ORDER BY topicId DESC";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Topic topic = new Topic();
                    topic.setTopicId(rs.getInt("topicId"));
                    topic.setTitle(rs.getString("title"));
                    topic.setDescription(rs.getString("description"));
                    topic.setUserUserId(rs.getInt("user_userID"));
                    topics.add(topic);
                }
            }
        }
        return topics;
    }
}