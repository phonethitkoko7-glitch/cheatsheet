// cheatsheet/controllers/ProgressionServlet.java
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
import cheatsheet.models.Progression;
import cheatsheet.models.Section;
import cheatsheet.persistance.DBConnection;
import cheatsheet.persistance.ProgressionDAO;
import cheatsheet.persistance.SectionDAO;

@WebServlet("/progression")
public class ProgressionServlet extends HttpServlet {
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
            ProgressionDAO progressionDAO = new ProgressionDAO(conn);
            SectionDAO sectionDAO = new SectionDAO(conn);
            
            if ("add".equals(action)) {
                // Show add form - need sections for dropdown
                List<Section> sections = sectionDAO.getAllSections();
                request.setAttribute("sections", sections);
                request.getRequestDispatcher("/WEB-INF/view/addProgressionForm.jsp").forward(request, response);
                
            } else if ("edit".equals(action)) {
                // Show edit form with existing data
                String progressionIdParam = request.getParameter("progressionId");
                if (progressionIdParam == null || progressionIdParam.isEmpty()) {
                    response.sendRedirect("dashboard");
                    return;
                }
                
                int progressionId = Integer.parseInt(progressionIdParam);
                Progression progression = progressionDAO.getProgressionById(progressionId);
                List<Section> sections = sectionDAO.getAllSections();
                
                if (progression == null) {
                    response.sendRedirect("dashboard");
                    return;
                }
                
                request.setAttribute("progression", progression);
                request.setAttribute("sections", sections);
                request.getRequestDispatcher("/WEB-INF/view/editProgressionForm.jsp").forward(request, response);
                
            } else if ("delete".equals(action)) {
                // Delete progression
                String progressionIdParam = request.getParameter("progressionId");
                if (progressionIdParam == null || progressionIdParam.isEmpty()) {
                    response.sendRedirect("dashboard");
                    return;
                }
                
                int progressionId = Integer.parseInt(progressionIdParam);
                progressionDAO.deleteProgression(progressionId);
                response.sendRedirect("dashboard?progressionDeleted=1");
                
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
            ProgressionDAO dao = new ProgressionDAO(conn);
            
            if ("add".equals(action)) {
                // Create new progression
                String formula = request.getParameter("formula");
                String exampleKey = request.getParameter("exampleKey");
                String exampleSong = request.getParameter("exampleSong");
                String sectionIdParam = request.getParameter("sectionId");
                
                if (formula == null || formula.trim().isEmpty() || sectionIdParam == null) {
                    response.sendRedirect("dashboard?error=1");
                    return;
                }
                
                Progression progression = new Progression();
                progression.setFormula(formula.trim());
                progression.setExampleKey(exampleKey);
                progression.setExampleSong(exampleSong);
                progression.setSectionSectionId(Integer.parseInt(sectionIdParam));
                
                boolean success = dao.addProgression(progression);
                
                if (success) {
                    response.sendRedirect("dashboard?progressionAdded=1");
                } else {
                    response.sendRedirect("dashboard?error=1");
                }
                
            } else if ("edit".equals(action)) {
                // Update existing progression
                String progressionIdParam = request.getParameter("progressionId");
                String formula = request.getParameter("formula");
                String exampleKey = request.getParameter("exampleKey");
                String exampleSong = request.getParameter("exampleSong");
                String sectionIdParam = request.getParameter("sectionId");
                
                if (progressionIdParam == null || formula == null || formula.trim().isEmpty()) {
                    response.sendRedirect("dashboard");
                    return;
                }
                
                int progressionId = Integer.parseInt(progressionIdParam);
                
                Progression progression = new Progression();
                progression.setProgressionId(progressionId);
                progression.setFormula(formula.trim());
                progression.setExampleKey(exampleKey);
                progression.setExampleSong(exampleSong);
                progression.setSectionSectionId(Integer.parseInt(sectionIdParam));
                
                boolean success = dao.updateProgression(progression);
                
                if (success) {
                    response.sendRedirect("dashboard?progressionUpdated=1");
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