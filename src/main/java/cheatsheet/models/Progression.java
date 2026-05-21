// cheatsheet/models/Progression.java
package cheatsheet.models;

public class Progression {
    private int progressionId;
    private String formula;
    private String exampleKey;
    private String exampleSong;
    private int sectionSectionId;
    private String sectionTitle;  // For display (join with section)
    
    public Progression() {}
    
    public Progression(int progressionId, String formula, String exampleKey, String exampleSong, int sectionSectionId) {
        this.progressionId = progressionId;
        this.formula = formula;
        this.exampleKey = exampleKey;
        this.exampleSong = exampleSong;
        this.sectionSectionId = sectionSectionId;
    }
    
    // Getters and Setters
    public int getProgressionId() {
        return progressionId;
    }
    
    public void setProgressionId(int progressionId) {
        this.progressionId = progressionId;
    }
    
    public String getFormula() {
        return formula;
    }
    
    public void setFormula(String formula) {
        this.formula = formula;
    }
    
    public String getExampleKey() {
        return exampleKey;
    }
    
    public void setExampleKey(String exampleKey) {
        this.exampleKey = exampleKey;
    }
    
    public String getExampleSong() {
        return exampleSong;
    }
    
    public void setExampleSong(String exampleSong) {
        this.exampleSong = exampleSong;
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
}