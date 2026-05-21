package cheatsheet.persistance;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import cheatsheet.models.Item;

public class ItemDAO {
    private Connection conn;
    
    public ItemDAO(Connection conn) {
        this.conn = conn;
    }
    
    // CREATE - Add new item (FIXED)
    public boolean addItem(Item item) throws SQLException {
        String sql = "INSERT INTO item (name, tabSnippet, notes, section_sectionId) VALUES (?, ?, ?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setString(1, item.getName());
            stmt.setString(2, item.getTabSnippet());     // ✅ FIXED: was index 3
            stmt.setString(3, item.getNotes());          // ✅ FIXED: was index 4
            stmt.setInt(4, item.getSectionSectionId());  // ✅ FIXED: was index 5
            
            int affectedRows = stmt.executeUpdate();
            
            if (affectedRows > 0) {
                try (ResultSet rs = stmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        item.setItemId(rs.getInt(1));
                    }
                }
                return true;
            }
            return false;
        }
    }
    
    // READ - Get all items with section titles AND topicId
    public List<Item> getAllItems() throws SQLException {
        List<Item> items = new ArrayList<>();
        String sql = "SELECT i.*, s.title as sectionTitle, s.topic_topicId as topicId FROM item i " +
                     "LEFT JOIN section s ON i.section_sectionId = s.sectionId " +
                     "ORDER BY i.itemId DESC";
        
        try (Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Item item = new Item();
                item.setItemId(rs.getInt("itemId"));
                item.setName(rs.getString("name"));
                item.setTabSnippet(rs.getString("tabSnippet"));
                item.setNotes(rs.getString("notes"));
                item.setSectionSectionId(rs.getInt("section_sectionId"));
                item.setSectionTitle(rs.getString("sectionTitle"));
                item.setTopicId(rs.getInt("topicId"));
                items.add(item);
            }
        }
        return items;
    }
    
    // READ - Get items by section ID
    public List<Item> getItemsBySectionId(int sectionId) throws SQLException {
        List<Item> items = new ArrayList<>();
        String sql = "SELECT i.*, s.title as sectionTitle, s.topic_topicId as topicId FROM item i " +
                     "LEFT JOIN section s ON i.section_sectionId = s.sectionId " +
                     "WHERE i.section_sectionId = ? ORDER BY i.itemId ASC";
        
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, sectionId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Item item = new Item();
                    item.setItemId(rs.getInt("itemId"));
                    item.setName(rs.getString("name"));
                    item.setTabSnippet(rs.getString("tabSnippet"));
                    item.setNotes(rs.getString("notes"));
                    item.setSectionSectionId(rs.getInt("section_sectionId"));
                    item.setSectionTitle(rs.getString("sectionTitle"));
                    item.setTopicId(rs.getInt("topicId"));
                    items.add(item);
                }
            }
        }
        return items;
    }
    
    // READ - Get single item by ID
    public Item getItemById(int itemId) throws SQLException {
        String sql = "SELECT i.*, s.title as sectionTitle, s.topic_topicId as topicId FROM item i " +
                     "LEFT JOIN section s ON i.section_sectionId = s.sectionId " +
                     "WHERE i.itemId = ?";
        
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, itemId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Item item = new Item();
                    item.setItemId(rs.getInt("itemId"));
                    item.setName(rs.getString("name"));
                    item.setTabSnippet(rs.getString("tabSnippet"));
                    item.setNotes(rs.getString("notes"));
                    item.setSectionSectionId(rs.getInt("section_sectionId"));
                    item.setSectionTitle(rs.getString("sectionTitle"));
                    item.setTopicId(rs.getInt("topicId"));
                    return item;
                }
            }
        }
        return null;
    }
    
    // UPDATE - Update item (FIXED parameter order)
    public boolean updateItem(Item item) throws SQLException {
        String sql = "UPDATE item SET name = ?, tabSnippet = ?, notes = ?, section_sectionId = ? WHERE itemId = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, item.getName());
            stmt.setString(2, item.getTabSnippet());
            stmt.setString(3, item.getNotes());
            stmt.setInt(4, item.getSectionSectionId());
            stmt.setInt(5, item.getItemId());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    // DELETE - Delete item
    public boolean deleteItem(int itemId) throws SQLException {
        String sql = "DELETE FROM item WHERE itemId = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, itemId);
            return stmt.executeUpdate() > 0;
        }
    }
}