// cheatsheet/persistance/ProgressionDAO.java
package cheatsheet.persistance;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import cheatsheet.models.Progression;

public class ProgressionDAO {
    private Connection conn;
    
    public ProgressionDAO(Connection conn) {
        this.conn = conn;
    }
    
    // CREATE - Add new progression
    public boolean addProgression(Progression progression) throws SQLException {
        String sql = "INSERT INTO progression (formula, exampleKey, exampleSong, section_sectionId) VALUES (?, ?, ?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setString(1, progression.getFormula());
            stmt.setString(2, progression.getExampleKey());
            stmt.setString(3, progression.getExampleSong());
            stmt.setInt(4, progression.getSectionSectionId());
            
            int affectedRows = stmt.executeUpdate();
            
            if (affectedRows > 0) {
                try (ResultSet rs = stmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        progression.setProgressionId(rs.getInt(1));
                    }
                }
                return true;
            }
            return false;
        }
    }
    
    // READ - Get all progressions with section titles
    public List<Progression> getAllProgressions() throws SQLException {
        List<Progression> progressions = new ArrayList<>();
        String sql = "SELECT p.*, s.title as sectionTitle FROM progression p " +
                     "LEFT JOIN section s ON p.section_sectionId = s.sectionId " +
                     "ORDER BY p.progressionId DESC";
        
        try (Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Progression progression = new Progression();
                progression.setProgressionId(rs.getInt("progressionID"));
                progression.setFormula(rs.getString("formula"));
                progression.setExampleKey(rs.getString("exampleKey"));
                progression.setExampleSong(rs.getString("exampleSong"));
                progression.setSectionSectionId(rs.getInt("section_sectionId"));
                progression.setSectionTitle(rs.getString("sectionTitle"));
                progressions.add(progression);
            }
        }
        return progressions;
    }
    
    // READ - Get progressions by section ID
    public List<Progression> getProgressionsBySectionId(int sectionId) throws SQLException {
        List<Progression> progressions = new ArrayList<>();
        String sql = "SELECT p.*, s.title as sectionTitle FROM progression p " +
                     "LEFT JOIN section s ON p.section_sectionId = s.sectionId " +
                     "WHERE p.section_sectionId = ? ORDER BY p.progressionId ASC";
        
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, sectionId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Progression progression = new Progression();
                    progression.setProgressionId(rs.getInt("progressionID"));
                    progression.setFormula(rs.getString("formula"));
                    progression.setExampleKey(rs.getString("exampleKey"));
                    progression.setExampleSong(rs.getString("exampleSong"));
                    progression.setSectionSectionId(rs.getInt("section_sectionId"));
                    progression.setSectionTitle(rs.getString("sectionTitle"));
                    progressions.add(progression);
                }
            }
        }
        return progressions;
    }
    
    // READ - Get single progression by ID
    public Progression getProgressionById(int progressionId) throws SQLException {
        String sql = "SELECT p.*, s.title as sectionTitle FROM progression p " +
                     "LEFT JOIN section s ON p.section_sectionId = s.sectionId " +
                     "WHERE p.progressionID = ?";
        
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, progressionId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Progression progression = new Progression();
                    progression.setProgressionId(rs.getInt("progressionID"));
                    progression.setFormula(rs.getString("formula"));
                    progression.setExampleKey(rs.getString("exampleKey"));
                    progression.setExampleSong(rs.getString("exampleSong"));
                    progression.setSectionSectionId(rs.getInt("section_sectionId"));
                    progression.setSectionTitle(rs.getString("sectionTitle"));
                    return progression;
                }
            }
        }
        return null;
    }
    
    // UPDATE - Update progression
    public boolean updateProgression(Progression progression) throws SQLException {
        String sql = "UPDATE progression SET formula = ?, exampleKey = ?, exampleSong = ?, section_sectionId = ? WHERE progressionID = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, progression.getFormula());
            stmt.setString(2, progression.getExampleKey());
            stmt.setString(3, progression.getExampleSong());
            stmt.setInt(4, progression.getSectionSectionId());
            stmt.setInt(5, progression.getProgressionId());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    // DELETE - Delete progression
    public boolean deleteProgression(int progressionId) throws SQLException {
        String sql = "DELETE FROM progression WHERE progressionID = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, progressionId);
            return stmt.executeUpdate() > 0;
        }
    }
}