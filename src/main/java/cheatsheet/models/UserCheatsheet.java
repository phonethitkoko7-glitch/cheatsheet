// cheatsheet/models/UserCheatsheet.java
package cheatsheet.models;

import java.sql.Timestamp;
import java.util.List;

public class UserCheatsheet {
    private int cheatsheetId;
    private int userId;
    private String userName;
    private String title;
    private String description;
    private boolean isPublic;
    private Timestamp createdAt;
    private List<Item> items;
    
    // Constructors
    public UserCheatsheet() {}
    
    public UserCheatsheet(int cheatsheetId, int userId, String title, String description, boolean isPublic, Timestamp createdAt) {
        this.cheatsheetId = cheatsheetId;
        this.userId = userId;
        this.title = title;
        this.description = description;
        this.isPublic = isPublic;
        this.createdAt = createdAt;
    }
    
    // Getters and Setters
    public int getCheatsheetId() { return cheatsheetId; }
    public void setCheatsheetId(int cheatsheetId) { this.cheatsheetId = cheatsheetId; }
    
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    
    public String getUserName() { return userName; }
    public void setUserName(String userName) { this.userName = userName; }
    
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public boolean isIsPublic() { return isPublic; }
    public void setIsPublic(boolean isPublic) { this.isPublic = isPublic; }
    
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
    
    public List<Item> getItems() { return items; }
    public void setItems(List<Item> items) { this.items = items; }

}