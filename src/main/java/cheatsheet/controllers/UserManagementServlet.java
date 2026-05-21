package cheatsheet.controllers;

import java.io.IOException;
import java.sql.Connection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import cheatsheet.models.User;
import cheatsheet.persistance.DBConnection;
import cheatsheet.persistance.UserDAO;

@WebServlet("/admin/users")
public class UserManagementServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Handle GET requests (delete user)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");
        
        if (currentUser == null || !"admin".equals(currentUser.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String action = request.getParameter("action");
        String userIdParam = request.getParameter("userId");
        
        try {
            Connection conn = DBConnection.getConnection();
            UserDAO userDAO = new UserDAO(conn);
            
            if ("delete".equals(action) && userIdParam != null) {
                int userId = Integer.parseInt(userIdParam);
                if (userId != currentUser.getUserId()) {
                    userDAO.deleteUser(userId);
                }
            }
            
            conn.close();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        // Redirect back to dashboard
        response.sendRedirect(request.getContextPath() + "/dashboard");
    }
    
    // Handle POST requests (change role)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");
        
        if (currentUser == null || !"admin".equals(currentUser.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String action = request.getParameter("action");
        String userIdParam = request.getParameter("userId");
        String newRole = request.getParameter("role");
        
        try {
            Connection conn = DBConnection.getConnection();
            UserDAO userDAO = new UserDAO(conn);
            
            if ("changeRole".equals(action) && userIdParam != null && newRole != null) {
                int userId = Integer.parseInt(userIdParam);
                if (userId != currentUser.getUserId()) {
                    userDAO.updateUserRole(userId, newRole);
                }
            }
            
            conn.close();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        // Redirect back to dashboard
        response.sendRedirect(request.getContextPath() + "/dashboard");
    }
}