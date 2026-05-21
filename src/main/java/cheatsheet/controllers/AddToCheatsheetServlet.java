// cheatsheet/controllers/AddToCheatsheetServlet.java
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
import cheatsheet.persistance.UserCheatsheetDAO;

@WebServlet("/add-to-cheatsheet")
public class AddToCheatsheetServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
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
        String itemIdParam = request.getParameter("itemId");
        
        if (cheatsheetIdParam == null || itemIdParam == null) {
            response.sendError(400, "Missing parameters");
            return;
        }
        
        int cheatsheetId = Integer.parseInt(cheatsheetIdParam);
        int itemId = Integer.parseInt(itemIdParam);
        
        try {
            Connection conn = DBConnection.getConnection();
            UserCheatsheetDAO dao = new UserCheatsheetDAO(conn);
            
            boolean success = dao.addItemToCheatsheet(cheatsheetId, itemId);
            
            conn.close();
            
            if (success) {
                response.setStatus(200);
                response.getWriter().write("success");
            } else {
                response.setStatus(400);
                response.getWriter().write("failed");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(500);
            response.getWriter().write("error");
        }
    }
}