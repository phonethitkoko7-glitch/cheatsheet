// cheatsheet/controllers/SectionServlet.java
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
import cheatsheet.models.Section;
import cheatsheet.models.Topic;
import cheatsheet.persistance.DBConnection;
import cheatsheet.persistance.SectionDAO;
import cheatsheet.persistance.TopicDAO;

@WebServlet("/section")
public class SectionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            response.sendRedirect("login");
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            Connection conn = DBConnection.getConnection();
            SectionDAO sectionDAO = new SectionDAO(conn);
            TopicDAO topicDAO = new TopicDAO(conn);
            
            if ("add".equals(action)) {
                // Show add form - need topics for dropdown
                List<Topic> topics = topicDAO.getAllTopics();
                request.setAttribute("topics", topics);
                request.getRequestDispatcher("/WEB-INF/view/addSectionForm.jsp").forward(request, response);
                
            } else if ("edit".equals(action)) {
                // Show edit form with existing data
                String sectionIdParam = request.getParameter("sectionId");
                if (sectionIdParam == null || sectionIdParam.isEmpty()) {
                    response.sendRedirect("dashboard");
                    return;
                }
                
                int sectionId = Integer.parseInt(sectionIdParam);
                Section section = sectionDAO.getSectionById(sectionId);
                List<Topic> topics = topicDAO.getAllTopics();
                
                if (section == null) {
                    response.sendRedirect("dashboard");
                    return;
                }
                
                request.setAttribute("section", section);
                request.setAttribute("topics", topics);
                request.getRequestDispatcher("/WEB-INF/view/editSectionForm.jsp").forward(request, response);
                
            } else if ("delete".equals(action)) {
                // Delete section
                String sectionIdParam = request.getParameter("sectionId");
                if (sectionIdParam == null || sectionIdParam.isEmpty()) {
                    response.sendRedirect("dashboard");
                    return;
                }
                
                int sectionId = Integer.parseInt(sectionIdParam);
                sectionDAO.deleteSection(sectionId);
                response.sendRedirect("dashboard?sectionDeleted=1");
                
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
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            response.sendRedirect("login");
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            Connection conn = DBConnection.getConnection();
            SectionDAO dao = new SectionDAO(conn);
            
            if ("add".equals(action)) {
                // Create new section
                String title = request.getParameter("title");
                String contentType = request.getParameter("contentType");
                String topicIdParam = request.getParameter("topicId");
                
                if (title == null || title.trim().isEmpty() || topicIdParam == null) {
                    response.sendRedirect("dashboard?error=1");
                    return;
                }
                
                Section section = new Section();
                section.setTitle(title.trim());
                section.setContentType(contentType);
                section.setTopicTopicId(Integer.parseInt(topicIdParam));
                
                boolean success = dao.addSection(section);
                
                if (success) {
                    response.sendRedirect("dashboard?sectionAdded=1");
                } else {
                    response.sendRedirect("dashboard?error=1");
                }
                
            } else if ("edit".equals(action)) {
                // Update existing section
                String sectionIdParam = request.getParameter("sectionId");
                String title = request.getParameter("title");
                String contentType = request.getParameter("contentType");
                String topicIdParam = request.getParameter("topicId");
                
                if (sectionIdParam == null || title == null || title.trim().isEmpty()) {
                    response.sendRedirect("dashboard");
                    return;
                }
                
                int sectionId = Integer.parseInt(sectionIdParam);
                
                Section section = new Section();
                section.setSectionId(sectionId);
                section.setTitle(title.trim());
                section.setContentType(contentType);
                section.setTopicTopicId(Integer.parseInt(topicIdParam));
                
                boolean success = dao.updateSection(section);
                
                if (success) {
                    response.sendRedirect("dashboard?sectionUpdated=1");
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