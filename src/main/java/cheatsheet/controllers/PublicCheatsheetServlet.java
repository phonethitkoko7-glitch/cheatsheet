// cheatsheet/controllers/PublicCheatsheetServlet.java
package cheatsheet.controllers;

import java.io.IOException;
import java.sql.Connection;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import cheatsheet.models.Topic;
import cheatsheet.models.Item;
import cheatsheet.persistance.DBConnection;
import cheatsheet.persistance.TopicDAO;
import cheatsheet.persistance.ItemDAO;

@WebServlet("/public-cheatsheet")
public class PublicCheatsheetServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // NO LOGIN CHECK - PUBLIC ACCESS
        
        try {
            Connection conn = DBConnection.getConnection();
            TopicDAO topicDAO = new TopicDAO(conn);
            ItemDAO itemDAO = new ItemDAO(conn);
            
            List<Topic> topics = topicDAO.getAllTopics();
            List<Item> items = itemDAO.getAllItems();
            
            request.setAttribute("topics", topics);
            request.setAttribute("items", items);
            
            request.getRequestDispatcher("/WEB-INF/view/public-cheatsheet.jsp").forward(request, response);
            
            conn.close();
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(500, "Unable to load cheatsheet");
        }
    }
}