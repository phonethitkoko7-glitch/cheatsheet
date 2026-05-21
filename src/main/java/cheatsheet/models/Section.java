// cheatsheet/models/Section.java
package cheatsheet.models;

public class Section {
    private int sectionId;
    private String title;
    private String contentType;
    private int topicTopicId;
    private String topicTitle; // For display purposes
    
    public Section() {}
    
    public Section(int sectionId, String title, String contentType, int topicTopicId) {
        this.sectionId = sectionId;
        this.title = title;
        this.contentType = contentType;
        this.topicTopicId = topicTopicId;
    }
    
    // Getters and Setters
    public int getSectionId() {
        return sectionId;
    }
    
    public void setSectionId(int sectionId) {
        this.sectionId = sectionId;
    }
    
    public String getTitle() {
        return title;
    }
    
    public void setTitle(String title) {
        this.title = title;
    }
    
    public String getContentType() {
        return contentType;
    }
    
    public void setContentType(String contentType) {
        this.contentType = contentType;
    }
    
    public int getTopicTopicId() {
        return topicTopicId;
    }
    
    public void setTopicTopicId(int topicTopicId) {
        this.topicTopicId = topicTopicId;
    }
    
    public String getTopicTitle() {
        return topicTitle;
    }
    
    public void setTopicTitle(String topicTitle) {
        this.topicTitle = topicTitle;
    }
}