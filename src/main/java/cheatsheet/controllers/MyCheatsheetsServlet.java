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
import cheatsheet.persistance.DBConnection;
import cheatsheet.persistance.UserCheatsheetDAO;

@WebServlet("/my-cheatsheets")
public class MyCheatsheetsServlet extends HttpServlet {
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
        
        // ✅ HANDLE DELETE VIA GET (so delete link works)
        String action = request.getParameter("action");
        String cheatsheetIdParam = request.getParameter("cheatsheetId");
        
        if ("deleteCheatsheet".equals(action) && cheatsheetIdParam != null) {
            try {
                Connection conn = DBConnection.getConnection();
                UserCheatsheetDAO dao = new UserCheatsheetDAO(conn);
                int cheatsheetId = Integer.parseInt(cheatsheetIdParam);
                dao.deleteCheatsheet(cheatsheetId);
                conn.close();
                response.sendRedirect("my-cheatsheets?deleted=1");
                return;
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        
        // Normal GET request - load cheatsheets
        try {
            Connection conn = DBConnection.getConnection();
            UserCheatsheetDAO dao = new UserCheatsheetDAO(conn);
            
            // ✅ FIXED: Use getUserID() (capital D) - check your User model
            List<UserCheatsheet> myCheatsheets = dao.getCheatsheetsByUser(user.getUserId());
            List<UserCheatsheet> publicCheatsheets = dao.getPublicCheatsheets();
            
            request.setAttribute("myCheatsheets", myCheatsheets);
            request.setAttribute("publicCheatsheets", publicCheatsheets);
            request.getRequestDispatcher("/WEB-INF/view/my-cheatsheets.jsp").forward(request, response);
            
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
        
        String action = request.getParameter("action");
        String cheatsheetIdParam = request.getParameter("cheatsheetId");
        String itemIdParam = request.getParameter("itemId");
        
        try {
            Connection conn = DBConnection.getConnection();
            UserCheatsheetDAO dao = new UserCheatsheetDAO(conn);
            
            if ("deleteCheatsheet".equals(action) && cheatsheetIdParam != null) {
                int cheatsheetId = Integer.parseInt(cheatsheetIdParam);
                dao.deleteCheatsheet(cheatsheetId);
                response.sendRedirect("my-cheatsheets?deleted=1");
                return;
                
            } else if ("addItem".equals(action) && cheatsheetIdParam != null && itemIdParam != null) {
                int cheatsheetId = Integer.parseInt(cheatsheetIdParam);
                int itemId = Integer.parseInt(itemIdParam);
                dao.addItemToCheatsheet(cheatsheetId, itemId);
                response.sendRedirect("create-cheatsheet?cheatsheetId=" + cheatsheetId);
                return;
                
            } else if ("removeItem".equals(action) && cheatsheetIdParam != null && itemIdParam != null) {
                int cheatsheetId = Integer.parseInt(cheatsheetIdParam);
                int itemId = Integer.parseInt(itemIdParam);
                dao.removeItemFromCheatsheet(cheatsheetId, itemId);
                response.sendRedirect("view-cheatsheet?id=" + cheatsheetId);
                return;
            }
            
            conn.close();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        response.sendRedirect("my-cheatsheets");
    }
}