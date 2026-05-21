// cheatsheet/controllers/SearchServlet.java
package cheatsheet.controllers;

import java.io.IOException;
import java.sql.Connection;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


import cheatsheet.models.Topic;
import cheatsheet.models.Section;
import cheatsheet.models.Item;
import cheatsheet.models.Progression;
import cheatsheet.persistance.DBConnection;
import cheatsheet.persistance.TopicDAO;
import cheatsheet.persistance.SectionDAO;
import cheatsheet.persistance.ItemDAO;
import cheatsheet.persistance.ProgressionDAO;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String query = request.getParameter("q");
        
        // If no query or empty, redirect back
        if (query == null || query.trim().isEmpty()) {
            String referer = request.getHeader("Referer");
            response.sendRedirect(referer != null ? referer : "home");
            return;
        }
        
        String searchTerm = query.trim().toLowerCase();
        
        try {
            Connection conn = DBConnection.getConnection();
            TopicDAO topicDAO = new TopicDAO(conn);
            SectionDAO sectionDAO = new SectionDAO(conn);
            ItemDAO itemDAO = new ItemDAO(conn);
            ProgressionDAO progressionDAO = new ProgressionDAO(conn);
            
            // Get all data
            List<Topic> allTopics = topicDAO.getAllTopics();
            List<Section> allSections = sectionDAO.getAllSections();
            List<Item> allItems = itemDAO.getAllItems();
            List<Progression> allProgressions = progressionDAO.getAllProgressions();
            
            // Search in Topics
            List<Topic> topicResults = new ArrayList<>();
            for (Topic topic : allTopics) {
                if (topic.getTitle().toLowerCase().contains(searchTerm) ||
                    (topic.getDescription() != null && topic.getDescription().toLowerCase().contains(searchTerm))) {
                    topicResults.add(topic);
                }
            }
            
            // Search in Sections
            List<Section> sectionResults = new ArrayList<>();
            for (Section section : allSections) {
                if (section.getTitle().toLowerCase().contains(searchTerm)) {
                    sectionResults.add(section);
                }
            }
            
            // Search in Items
            List<Item> itemResults = new ArrayList<>();
            for (Item item : allItems) {
                if (item.getName().toLowerCase().contains(searchTerm) ||
                    (item.getNotes() != null && item.getNotes().toLowerCase().contains(searchTerm))) {
                    itemResults.add(item);
                }
            }
            
            // Search in Progressions
            List<Progression> progressionResults = new ArrayList<>();
            for (Progression prog : allProgressions) {
                if ((prog.getFormula() != null && prog.getFormula().toLowerCase().contains(searchTerm)) ||
                    (prog.getExampleKey() != null && prog.getExampleKey().toLowerCase().contains(searchTerm)) ||
                    (prog.getExampleSong() != null && prog.getExampleSong().toLowerCase().contains(searchTerm))) {
                    progressionResults.add(prog);
                }
            }
            
            int totalResults = topicResults.size() + sectionResults.size() + itemResults.size() + progressionResults.size();
            
            request.setAttribute("searchQuery", query);
            request.setAttribute("totalResults", totalResults);
            request.setAttribute("topics", topicResults);
            request.setAttribute("sections", sectionResults);
            request.setAttribute("items", itemResults);
            request.setAttribute("progressions", progressionResults);
            
            request.getRequestDispatcher("/WEB-INF/view/searchResults.jsp").forward(request, response);
            
            conn.close();
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("home");
        }
    }
}