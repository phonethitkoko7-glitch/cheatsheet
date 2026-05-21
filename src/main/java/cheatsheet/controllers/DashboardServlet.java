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

import cheatsheet.models.User;
import cheatsheet.models.Item;
import cheatsheet.models.Section;
import cheatsheet.models.Topic;
import cheatsheet.models.Progression;
import cheatsheet.persistance.DBConnection;
import cheatsheet.persistance.ItemDAO;
import cheatsheet.persistance.SectionDAO;
import cheatsheet.persistance.TopicDAO;
import cheatsheet.persistance.ProgressionDAO;
import cheatsheet.persistance.UserDAO;  // ✅ ADD THIS IMPORT


@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        // Check if user is logged in and is admin
        if (user == null) {
            response.sendRedirect("login");
            return;
        }
        
        if (!"admin".equals(user.getRole())) {
            response.sendRedirect("home");
            return;
        }
        
        try {
            Connection conn = DBConnection.getConnection();
            
            // Create DAO instances
            TopicDAO topicDAO = new TopicDAO(conn);
            SectionDAO sectionDAO = new SectionDAO(conn);
            ItemDAO itemDAO = new ItemDAO(conn);
            ProgressionDAO progressionDAO = new ProgressionDAO(conn);
            UserDAO userDAO = new UserDAO(conn);  // ✅ ADD THIS
            
            // Load all topics
            List<Topic> topics = topicDAO.getAllTopics();
            request.setAttribute("topics", topics);
            
            // Load all sections
            List<Section> sections = sectionDAO.getAllSections();
            request.setAttribute("sections", sections);

            // Load all items
            List<Item> items = itemDAO.getAllItems();
            request.setAttribute("items", items);
            
            // Load all progressions
            List<Progression> progressions = progressionDAO.getAllProgressions();
            request.setAttribute("progressions", progressions);
            
            // ✅ LOAD ALL USERS for User Management tab
            List<User> users = userDAO.getAllUsers();
            request.setAttribute("users", users);
            
            // Forward to dashboard
            request.getRequestDispatcher("/WEB-INF/view/dashboard.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login?error=1");
        }
    }
}