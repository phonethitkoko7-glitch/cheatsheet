package cheatsheet.controllers;

import java.io.IOException;
import java.sql.Connection;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import cheatsheet.models.Topic;
import cheatsheet.models.Section;
import cheatsheet.models.Item;
import cheatsheet.models.Progression;
import cheatsheet.models.User;
import cheatsheet.persistance.DBConnection;
import cheatsheet.persistance.TopicDAO;
import cheatsheet.persistance.SectionDAO;
import cheatsheet.persistance.ItemDAO;
import cheatsheet.persistance.ProgressionDAO;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        // If not logged in, redirect to login
        if (user == null) {
            response.sendRedirect("login");
            return;
        }
        
        try {
            Connection conn = DBConnection.getConnection();
            
            // Initialize all DAOs
            TopicDAO topicDAO = new TopicDAO(conn);
            SectionDAO sectionDAO = new SectionDAO(conn);
            ItemDAO itemDAO = new ItemDAO(conn);
            ProgressionDAO progressionDAO = new ProgressionDAO(conn);
            
            // Load all data
            List<Topic> topics = topicDAO.getAllTopics();
            List<Section> sections = sectionDAO.getAllSections();
            List<Item> items = itemDAO.getAllItems();
            List<Progression> progressions = progressionDAO.getAllProgressions();
            
            // Set attributes for JSP
            request.setAttribute("topics", topics);
            request.setAttribute("sections", sections);
            request.setAttribute("items", items);
            request.setAttribute("progressions", progressions);
            
            // Debug - print to console
            System.out.println("HomeServlet loaded: " + topics.size() + " topics, " + 
                             sections.size() + " sections, " + 
                             items.size() + " items, " + 
                             progressions.size() + " progressions");
            
            // ✅ FIXED: Forward to correct JSP file name
            request.getRequestDispatcher("/WEB-INF/view/home"
            		+ ".jsp").forward(request, response);
            
            conn.close();
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login");
        }
    }
}