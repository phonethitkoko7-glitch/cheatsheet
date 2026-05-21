package cheatsheet.persistance;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import cheatsheet.models.Item;
import cheatsheet.models.UserCheatsheet;

public class UserCheatsheetDAO {
    private Connection conn;
    
    public UserCheatsheetDAO(Connection conn) {
        this.conn = conn;
    }
    
    // Create a new cheatsheet
    public int createCheatsheet(UserCheatsheet cheatsheet) throws SQLException {
        String sql = "INSERT INTO user_cheatsheet (userId, title, description, isPublic) VALUES (?, ?, ?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setInt(1, cheatsheet.getUserId());
            stmt.setString(2, cheatsheet.getTitle());
            stmt.setString(3, cheatsheet.getDescription());
            stmt.setBoolean(4, cheatsheet.isIsPublic());
            
            stmt.executeUpdate();
            
            try (ResultSet rs = stmt.getGeneratedKeys()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return -1;
    }
    
    // Get all cheatsheets by user
    public List<UserCheatsheet> getCheatsheetsByUser(int userId) throws SQLException {
        List<UserCheatsheet> cheatsheets = new ArrayList<>();
        String sql = "SELECT * FROM user_cheatsheet WHERE userId = ? ORDER BY createdAt DESC";
        
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    UserCheatsheet cs = new UserCheatsheet();
                    cs.setCheatsheetId(rs.getInt("cheatsheetId"));
                    cs.setUserId(rs.getInt("userId"));
                    cs.setTitle(rs.getString("title"));
                    cs.setDescription(rs.getString("description"));
                    cs.setIsPublic(rs.getBoolean("isPublic"));
                    cs.setCreatedAt(rs.getTimestamp("createdAt"));
                    cheatsheets.add(cs);
                }
            }
        }
        return cheatsheets;
    }
    
    // Get public cheatsheets
    public List<UserCheatsheet> getPublicCheatsheets() throws SQLException {
        List<UserCheatsheet> cheatsheets = new ArrayList<>();
        String sql = "SELECT c.*, u.name as userName FROM user_cheatsheet c " +
                     "JOIN user u ON c.userId = u.userID " +
                     "WHERE c.isPublic = TRUE ORDER BY c.createdAt DESC";
        
        try (Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                UserCheatsheet cs = new UserCheatsheet();
                cs.setCheatsheetId(rs.getInt("cheatsheetId"));
                cs.setUserId(rs.getInt("userId"));
                cs.setUserName(rs.getString("userName"));
                cs.setTitle(rs.getString("title"));
                cs.setDescription(rs.getString("description"));
                cs.setIsPublic(rs.getBoolean("isPublic"));
                cs.setCreatedAt(rs.getTimestamp("createdAt"));
                cheatsheets.add(cs);
            }
        }
        return cheatsheets;
    }
    
    // Get single cheatsheet with items
    public UserCheatsheet getCheatsheetById(int cheatsheetId) throws SQLException {
        String sql = "SELECT c.*, u.name as userName FROM user_cheatsheet c " +
                     "JOIN user u ON c.userId = u.userID WHERE c.cheatsheetId = ?";
        
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, cheatsheetId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    UserCheatsheet cs = new UserCheatsheet();
                    cs.setCheatsheetId(rs.getInt("cheatsheetId"));
                    cs.setUserId(rs.getInt("userId"));
                    cs.setUserName(rs.getString("userName"));
                    cs.setTitle(rs.getString("title"));
                    cs.setDescription(rs.getString("description"));
                    cs.setIsPublic(rs.getBoolean("isPublic"));
                    cs.setCreatedAt(rs.getTimestamp("createdAt"));
                    
                    // Load items in this cheatsheet
                    List<Item> items = getCheatsheetItems(cheatsheetId);
                    cs.setItems(items);
                    
                    return cs;
                }
            }
        }
        return null;
    }
    
    // Get items in a cheatsheet
    public List<Item> getCheatsheetItems(int cheatsheetId) throws SQLException {
        List<Item> items = new ArrayList<>();
        String sql = "SELECT i.*, s.title as sectionTitle FROM cheatsheet_item ci " +
                     "JOIN item i ON ci.itemId = i.itemId " +
                     "LEFT JOIN section s ON i.section_sectionId = s.sectionId " +
                     "WHERE ci.cheatsheetId = ? ORDER BY ci.addedAt ASC";
        
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, cheatsheetId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Item item = new Item();
                    item.setItemId(rs.getInt("itemId"));
                    item.setName(rs.getString("name"));
                    item.setTabSnippet(rs.getString("tabSnippet"));
                    item.setNotes(rs.getString("notes"));
                    item.setSectionTitle(rs.getString("sectionTitle"));
                    items.add(item);
                }
            }
        }
        return items;
    }
    
    // Add item to cheatsheet
    public boolean addItemToCheatsheet(int cheatsheetId, int itemId) throws SQLException {
        String sql = "INSERT IGNORE INTO cheatsheet_item (cheatsheetId, itemId) VALUES (?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, cheatsheetId);
            stmt.setInt(2, itemId);
            return stmt.executeUpdate() > 0;
        }
    }
    
    // Remove item from cheatsheet
    public boolean removeItemFromCheatsheet(int cheatsheetId, int itemId) throws SQLException {
        String sql = "DELETE FROM cheatsheet_item WHERE cheatsheetId = ? AND itemId = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, cheatsheetId);
            stmt.setInt(2, itemId);
            return stmt.executeUpdate() > 0;
        }
    }
    
    public boolean updateCheatsheet(UserCheatsheet cheatsheet) throws SQLException {
        String sql = "UPDATE user_cheatsheet SET title = ?, description = ?, isPublic = ? WHERE cheatsheetId = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, cheatsheet.getTitle());
            stmt.setString(2, cheatsheet.getDescription());
            stmt.setBoolean(3, cheatsheet.isIsPublic());
            stmt.setInt(4, cheatsheet.getCheatsheetId());
            return stmt.executeUpdate() > 0;
        }
    }
    
    // Delete cheatsheet
    public boolean deleteCheatsheet(int cheatsheetId) throws SQLException {
        String sql = "DELETE FROM user_cheatsheet WHERE cheatsheetId = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, cheatsheetId);
            return stmt.executeUpdate() > 0;
        }
    }
}