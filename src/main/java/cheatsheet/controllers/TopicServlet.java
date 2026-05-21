// cheatsheet/controllers/TopicServlet.java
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
import cheatsheet.models.Topic;
import cheatsheet.persistance.DBConnection;
import cheatsheet.persistance.TopicDAO;

@WebServlet("/topic")
public class TopicServlet extends HttpServlet {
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
        
        String action = request.getParameter("action");
        
        try {
            Connection conn = DBConnection.getConnection();
            TopicDAO dao = new TopicDAO(conn);
            
            if ("add".equals(action)) {
                // Show add form
                request.getRequestDispatcher("/WEB-INF/view/addTopicForm.jsp").forward(request, response);
                
            } else if ("edit".equals(action)) {
                // Show edit form with existing data
                String topicIdParam = request.getParameter("topicId");
                if (topicIdParam == null || topicIdParam.isEmpty()) {
                    response.sendRedirect("dashboard");
                    return;
                }
                
                int topicId = Integer.parseInt(topicIdParam);
                Topic topic = dao.getTopicById(topicId);
                
                if (topic == null) {
                    response.sendRedirect("dashboard");
                    return;
                }
                
                request.setAttribute("topic", topic);
                request.getRequestDispatcher("/WEB-INF/view/editTopicForm.jsp").forward(request, response);
                
            } else if ("delete".equals(action)) {
                // Delete topic
                String topicIdParam = request.getParameter("topicId");
                if (topicIdParam == null || topicIdParam.isEmpty()) {
                    response.sendRedirect("dashboard");
                    return;
                }
                
                int topicId = Integer.parseInt(topicIdParam);
                dao.deleteTopic(topicId);
                response.sendRedirect("dashboard?topicDeleted=1");
                
            } else {
                // Default: redirect to dashboard (topics will be loaded by DashboardServlet)
                response.sendRedirect("dashboard");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("dashboard");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        // Check if user is logged in and is admin
        if (user == null || !"admin".equals(user.getRole())) {
            response.sendRedirect("login");
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            Connection conn = DBConnection.getConnection();
            TopicDAO dao = new TopicDAO(conn);
            
            if ("add".equals(action)) {
                // Create new topic
                String title = request.getParameter("title");
                String description = request.getParameter("description");
                
                // Validation
                if (title == null || title.trim().isEmpty()) {
                    request.setAttribute("error", "Title is required");
                    request.getRequestDispatcher("/WEB-INF/view/addTopicForm.jsp").forward(request, response);
                    return;
                }
                
                Topic topic = new Topic();
                topic.setTitle(title.trim());
                topic.setDescription(description != null ? description.trim() : "");
                topic.setUserUserId(user.getUserId());
                
                boolean success = dao.addTopic(topic);
                
                if (success) {
                    response.sendRedirect("dashboard?topicAdded=1");
                } else {
                    request.setAttribute("error", "Failed to add topic");
                    request.getRequestDispatcher("/WEB-INF/view/addTopicForm.jsp").forward(request, response);
                }
                
            } else if ("edit".equals(action)) {
                // Update existing topic
                String topicIdParam = request.getParameter("topicId");
                String title = request.getParameter("title");
                String description = request.getParameter("description");
                
                if (topicIdParam == null || title == null || title.trim().isEmpty()) {
                    response.sendRedirect("dashboard");
                    return;
                }
                
                int topicId = Integer.parseInt(topicIdParam);
                
                Topic topic = new Topic();
                topic.setTopicId(topicId);
                topic.setTitle(title.trim());
                topic.setDescription(description != null ? description.trim() : "");
                
                boolean success = dao.updateTopic(topic);
                
                if (success) {
                    response.sendRedirect("dashboard?topicUpdated=1");
                } else {
                    response.sendRedirect("dashboard?error=1");
                }
            } else {
                response.sendRedirect("dashboard");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("dashboard");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard");
        }
    }
}