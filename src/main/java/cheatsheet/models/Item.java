// cheatsheet/models/Item.java
package cheatsheet.models;

public class Item {
    private int itemId;
    private String name;
    
    private String tabSnippet;
    private String notes;
    private int sectionSectionId;
    private String sectionTitle;
    private int topicId;  // ✅ ADD THIS LINE
    
    // Constructors
    public Item() {}
    
    public Item(int itemId, String name, String tabSnippet, String notes, int sectionSectionId) {
        this.itemId = itemId;
        this.name = name;
        this.tabSnippet = tabSnippet;
        this.notes = notes;
        this.sectionSectionId = sectionSectionId;
    }
    
    // Getters and Setters
    public int getItemId() {
        return itemId;
    }
    
    public void setItemId(int itemId) {
        this.itemId = itemId;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    
    public String getTabSnippet() {
        return tabSnippet;
    }
    
    public void setTabSnippet(String tabSnippet) {
        this.tabSnippet = tabSnippet;
    }
    
    public String getNotes() {
        return notes;
    }
    
    public void setNotes(String notes) {
        this.notes = notes;
    }
    
    public int getSectionSectionId() {
        return sectionSectionId;
    }
    
    public void setSectionSectionId(int sectionSectionId) {
        this.sectionSectionId = sectionSectionId;
    }
    
    public String getSectionTitle() {
        return sectionTitle;
    }
    
    public void setSectionTitle(String sectionTitle) {
        this.sectionTitle = sectionTitle;
    }
    
    // ✅ ADD THIS GETTER AND SETTER
    public int getTopicId() {
        return topicId;
    }
    
    public void setTopicId(int topicId) {
        this.topicId = topicId;
    }
}