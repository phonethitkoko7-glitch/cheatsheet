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

@WebServlet("/view-cheatsheet")
public class ViewCheatsheetServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String cheatsheetIdParam = request.getParameter("id");
        if (cheatsheetIdParam == null) {
            response.sendRedirect("my-cheatsheets");
            return;
        }
        
        int cheatsheetId = Integer.parseInt(cheatsheetIdParam);
        
        try {
            Connection conn = DBConnection.getConnection();
            UserCheatsheetDAO dao = new UserCheatsheetDAO(conn);
            
            UserCheatsheet cheatsheet = dao.getCheatsheetById(cheatsheetId);
            
            if (cheatsheet == null) {
                response.sendRedirect("my-cheatsheets");
                return;
            }
            
            HttpSession session = request.getSession();
            User user = (User) session.getAttribute("user");
            
            // Check if user is logged in
            if (user == null) {
                response.sendRedirect("login");
                return;
            }
            
            // Check access: if private cheatsheet, only owner can view
            // if public cheatsheet, any logged-in user can view
            if (!cheatsheet.isIsPublic() && user.getUserId() != cheatsheet.getUserId()) {
                // Private cheatsheet - not owner
                response.sendRedirect("my-cheatsheets");
                return;
            }
            
            request.setAttribute("cheatsheet", cheatsheet);
            request.getRequestDispatcher("/WEB-INF/view/view-cheatsheet.jsp").forward(request, response);
            
            conn.close();
            
        } catch (NumberFormatException e) {
            response.sendRedirect("my-cheatsheets");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("my-cheatsheets");
        }
    }
}