// cheatsheet/controllers/EditCheatsheetServlet.java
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
import cheatsheet.models.UserCheatsheet;
import cheatsheet.persistance.DBConnection;
import cheatsheet.persistance.UserCheatsheetDAO;

@WebServlet("/edit-cheatsheet")
public class EditCheatsheetServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Show edit form
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login");
            return;
        }
        
        String cheatsheetIdParam = request.getParameter("id");
        if (cheatsheetIdParam == null) {
            response.sendRedirect("my-cheatsheets");
            return;
        }
        
        try {
            Connection conn = DBConnection.getConnection();
            UserCheatsheetDAO dao = new UserCheatsheetDAO(conn);
            
            int cheatsheetId = Integer.parseInt(cheatsheetIdParam);
            UserCheatsheet cheatsheet = dao.getCheatsheetById(cheatsheetId);
            
            if (cheatsheet == null || cheatsheet.getUserId() != user.getUserId()) {
                response.sendRedirect("my-cheatsheets");
                return;
            }
            
            request.setAttribute("cheatsheet", cheatsheet);
            request.getRequestDispatcher("/WEB-INF/view/edit-cheatsheet.jsp").forward(request, response);
            
            conn.close();
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("my-cheatsheets");
        }
    }
    
    // Process edit form
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login");
            return;
        }
        
        String cheatsheetIdParam = request.getParameter("cheatsheetId");
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        boolean isPublic = "true".equals(request.getParameter("isPublic"));
        
        try {
            Connection conn = DBConnection.getConnection();
            UserCheatsheetDAO dao = new UserCheatsheetDAO(conn);
            
            int cheatsheetId = Integer.parseInt(cheatsheetIdParam);
            
            // Verify ownership
            UserCheatsheet existing = dao.getCheatsheetById(cheatsheetId);
            if (existing == null || existing.getUserId() != user.getUserId()) {
                response.sendRedirect("my-cheatsheets");
                return;
            }
            
            UserCheatsheet cheatsheet = new UserCheatsheet();
            cheatsheet.setCheatsheetId(cheatsheetId);
            cheatsheet.setTitle(title);
            cheatsheet.setDescription(description);
            cheatsheet.setIsPublic(isPublic);
            
            boolean success = dao.updateCheatsheet(cheatsheet);
            
            conn.close();
            
            if (success) {
                response.sendRedirect("my-cheatsheets?updated=1");
            } else {
                response.sendRedirect("edit-cheatsheet?id=" + cheatsheetId + "&error=1");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("my-cheatsheets");
        }
    }
}