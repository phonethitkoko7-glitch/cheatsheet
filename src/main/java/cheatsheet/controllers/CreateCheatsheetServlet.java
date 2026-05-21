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
import cheatsheet.models.UserCheatsheet;
import cheatsheet.models.Item;
import cheatsheet.persistance.DBConnection;
import cheatsheet.persistance.UserCheatsheetDAO;
import cheatsheet.persistance.ItemDAO;

@WebServlet("/create-cheatsheet")
public class CreateCheatsheetServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login");
            return;
        }
        
        try {
            Connection conn = DBConnection.getConnection();
            ItemDAO itemDAO = new ItemDAO(conn);
            UserCheatsheetDAO cheatsheetDAO = new UserCheatsheetDAO(conn);
            
            // Get all available scales
            List<Item> allItems = itemDAO.getAllItems();
            
            // Get user's cheatsheets
            List<UserCheatsheet> userCheatsheets = cheatsheetDAO.getCheatsheetsByUser(user.getUserId());
            
            // Get public cheatsheets from others
            List<UserCheatsheet> publicCheatsheets = cheatsheetDAO.getPublicCheatsheets();
            
            // Get current cheatsheetId from URL parameter (for adding scales)
            String cheatsheetIdParam = request.getParameter("cheatsheetId");
            int currentCheatsheetId = 0;
            UserCheatsheet currentCheatsheet = null;
            
            if (cheatsheetIdParam != null && !cheatsheetIdParam.isEmpty()) {
                currentCheatsheetId = Integer.parseInt(cheatsheetIdParam);
                session.setAttribute("currentCheatsheetId", currentCheatsheetId);
                // Load the cheatsheet with its items
                currentCheatsheet = cheatsheetDAO.getCheatsheetById(currentCheatsheetId);
            } else if (session.getAttribute("currentCheatsheetId") != null) {
                currentCheatsheetId = (int) session.getAttribute("currentCheatsheetId");
                currentCheatsheet = cheatsheetDAO.getCheatsheetById(currentCheatsheetId);
            }
            
            request.setAttribute("items", allItems);
            request.setAttribute("userCheatsheets", userCheatsheets);
            request.setAttribute("publicCheatsheets", publicCheatsheets);
            request.setAttribute("currentCheatsheetId", currentCheatsheetId);
            request.setAttribute("cheatsheet", currentCheatsheet);
            
            request.getRequestDispatcher("/WEB-INF/view/create-cheatsheet.jsp").forward(request, response);
            
            conn.close();
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("home");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login");
            return;
        }
        
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        boolean isPublic = "true".equals(request.getParameter("isPublic"));
        
        try {
            Connection conn = DBConnection.getConnection();
            UserCheatsheetDAO dao = new UserCheatsheetDAO(conn);
            
            UserCheatsheet cheatsheet = new UserCheatsheet();
            cheatsheet.setUserId(user.getUserId());
            cheatsheet.setTitle(title);
            cheatsheet.setDescription(description);
            cheatsheet.setIsPublic(isPublic);
            
            int cheatsheetId = dao.createCheatsheet(cheatsheet);
            
            // Store the new cheatsheet ID in session
            session.setAttribute("currentCheatsheetId", cheatsheetId);
            
            conn.close();
            
            // Redirect back with cheatsheetId parameter
            response.sendRedirect("create-cheatsheet?cheatsheetId=" + cheatsheetId + "&created=1");
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("create-cheatsheet?error=1");
        }
    }
}