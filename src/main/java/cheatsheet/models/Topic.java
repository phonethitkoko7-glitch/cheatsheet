// cheatsheet/models/Topic.java
package cheatsheet.models;

public class Topic {
    private int topicId;
    private String title;
    private String description;
    private int userUserId;
    
    // User reference (optional, for display)
    private String userName;
    
    // Constructors
    public Topic() {}
    
    public Topic(int topicId, String title, String description, int userUserId) {
        this.topicId = topicId;
        this.title = title;
        this.description = description;
        this.userUserId = userUserId;
    }
    
    // Getters and Setters
    public int getTopicId() {
        return topicId;
    }
    
    public void setTopicId(int topicId) {
        this.topicId = topicId;
    }
    
    public String getTitle() {
        return title;
    }
    
    public void setTitle(String title) {
        this.title = title;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public int getUserUserId() {
        return userUserId;
    }
    
    public void setUserUserId(int userUserId) {
        this.userUserId = userUserId;
    }
    
    public String getUserName() {
        return userName;
    }
    
    public void setUserName(String userName) {
        this.userName = userName;
    }
}