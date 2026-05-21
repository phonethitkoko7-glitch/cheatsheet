// cheatsheet/controllers/AllLessonsServlet.java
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
import cheatsheet.persistance.DBConnection;
import cheatsheet.persistance.ItemDAO;

@WebServlet("/all-lessons")
public class AllLessonsServlet extends HttpServlet {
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
            
            // Get ALL items (no limit)
            List<Item> allItems = itemDAO.getAllItems();
            request.setAttribute("items", allItems);
            request.setAttribute("totalItems", allItems.size());
            
            request.getRequestDispatcher("/WEB-INF/view/all-lessons.jsp").forward(request, response);
            
            conn.close();
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("home");
        }
    }
}