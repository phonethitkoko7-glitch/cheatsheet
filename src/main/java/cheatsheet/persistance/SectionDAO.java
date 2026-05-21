// cheatsheet/persistance/SectionDAO.java (Complete)
package cheatsheet.persistance;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import cheatsheet.models.Section;

public class SectionDAO {
    private Connection conn;
    
    public SectionDAO(Connection conn) {
        this.conn = conn;
    }
    
    // CREATE - Add new section
    public boolean addSection(Section section) throws SQLException {
        String sql = "INSERT INTO section (title, contentType, topic_topicId) VALUES (?, ?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setString(1, section.getTitle());
            stmt.setString(2, section.getContentType());
            stmt.setInt(3, section.getTopicTopicId());
            
            int affectedRows = stmt.executeUpdate();
            
            if (affectedRows > 0) {
                try (ResultSet rs = stmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        section.setSectionId(rs.getInt(1));
                    }
                }
                return true;
            }
            return false;
        }
    }
    
    // READ - Get all sections with topic names
    public List<Section> getAllSections() throws SQLException {
        List<Section> sections = new ArrayList<>();
        String sql = "SELECT s.*, t.title as topicTitle FROM section s " +
                     "LEFT JOIN topic t ON s.topic_topicId = t.topicId " +
                     "ORDER BY s.sectionId DESC";
        
        try (Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Section section = new Section();
                section.setSectionId(rs.getInt("sectionId"));
                section.setTitle(rs.getString("title"));
                section.setContentType(rs.getString("contentType"));
                section.setTopicTopicId(rs.getInt("topic_topicId"));
                section.setTopicTitle(rs.getString("topicTitle"));
                sections.add(section);
            }
        }
        return sections;
    }
    
    // READ - Get sections by topic ID
    public List<Section> getSectionsByTopicId(int topicId) throws SQLException {
        List<Section> sections = new ArrayList<>();
        String sql = "SELECT s.*, t.title as topicTitle FROM section s " +
                     "LEFT JOIN topic t ON s.topic_topicId = t.topicId " +
                     "WHERE s.topic_topicId = ? " +
                     "ORDER BY s.sectionId ASC";
        
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, topicId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Section section = new Section();
                    section.setSectionId(rs.getInt("sectionId"));
                    section.setTitle(rs.getString("title"));
                    section.setContentType(rs.getString("contentType"));
                    section.setTopicTopicId(rs.getInt("topic_topicId"));
                    section.setTopicTitle(rs.getString("topicTitle"));
                    sections.add(section);
                }
            }
        }
        return sections;
    }
    
    // READ - Get single section by ID
    public Section getSectionById(int sectionId) throws SQLException {
        String sql = "SELECT s.*, t.title as topicTitle FROM section s " +
                     "LEFT JOIN topic t ON s.topic_topicId = t.topicId " +
                     "WHERE s.sectionId = ?";
        
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, sectionId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Section section = new Section();
                    section.setSectionId(rs.getInt("sectionId"));
                    section.setTitle(rs.getString("title"));
                    section.setContentType(rs.getString("contentType"));
                    section.setTopicTopicId(rs.getInt("topic_topicId"));
                    section.setTopicTitle(rs.getString("topicTitle"));
                    return section;
                }
            }
        }
        return null;
    }
    
    // UPDATE - Update section
    public boolean updateSection(Section section) throws SQLException {
        String sql = "UPDATE section SET title = ?, contentType = ?, topic_topicId = ? WHERE sectionId = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, section.getTitle());
            stmt.setString(2, section.getContentType());
            stmt.setInt(3, section.getTopicTopicId());
            stmt.setInt(4, section.getSectionId());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    // DELETE - Delete section
    public boolean deleteSection(int sectionId) throws SQLException {
        String sql = "DELETE FROM section WHERE sectionId = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, sectionId);
            return stmt.executeUpdate() > 0;
        }
    }
}