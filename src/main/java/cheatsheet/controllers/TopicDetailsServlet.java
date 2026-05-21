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
import cheatsheet.models.Section;
import cheatsheet.models.Item;
import cheatsheet.models.Progression;  // ✅ Add this import
import cheatsheet.persistance.DBConnection;
import cheatsheet.persistance.TopicDAO;
import cheatsheet.persistance.SectionDAO;
import cheatsheet.persistance.ItemDAO;
import cheatsheet.persistance.ProgressionDAO;  // ✅ Add this import

@WebServlet("/topicDetails")
public class TopicDetailsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String topicIdParam = request.getParameter("topicId");
        if (topicIdParam == null || topicIdParam.isEmpty()) {
            response.sendRedirect("home");
            return;
        }
        
        try {
            int topicId = Integer.parseInt(topicIdParam);
            Connection conn = DBConnection.getConnection();
            
            TopicDAO topicDAO = new TopicDAO(conn);
            SectionDAO sectionDAO = new SectionDAO(conn);
            ItemDAO itemDAO = new ItemDAO(conn);
            ProgressionDAO progressionDAO = new ProgressionDAO(conn);  // ✅ Add ProgressionDAO
            
            // Get topic details
            Topic topic = topicDAO.getTopicById(topicId);
            if (topic == null) {
                response.sendRedirect("home");
                return;
            }
            
            // Get sections for this topic
            List<Section> sections = sectionDAO.getSectionsByTopicId(topicId);
            
            // For each section, get its items AND progressions
            for (Section section : sections) {
                // Get items for this section
                List<Item> items = itemDAO.getItemsBySectionId(section.getSectionId());
                request.setAttribute("items_" + section.getSectionId(), items);
                
                // ✅ Get progressions for this section
                List<Progression> progressions = progressionDAO.getProgressionsBySectionId(section.getSectionId());
                request.setAttribute("progressions_" + section.getSectionId(), progressions);
            }
            
            request.setAttribute("topic", topic);
            request.setAttribute("sections", sections);
            request.getRequestDispatcher("/WEB-INF/view/topicDetails.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendRedirect("home");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("home");
        }
    }
}