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
import cheatsheet.models.Section;
import cheatsheet.persistance.DBConnection;
import cheatsheet.persistance.ItemDAO;
import cheatsheet.persistance.SectionDAO;

@WebServlet("/item")
public class ItemServlet extends HttpServlet {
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
            ItemDAO itemDAO = new ItemDAO(conn);
            SectionDAO sectionDAO = new SectionDAO(conn);
            
            if ("add".equals(action)) {
                // Show add form - need sections for dropdown
                List<Section> sections = sectionDAO.getAllSections();
                request.setAttribute("sections", sections);
                request.getRequestDispatcher("/WEB-INF/view/addItemForm.jsp").forward(request, response);
                
            } else if ("edit".equals(action)) {
                // Show edit form with existing data
                String itemIdParam = request.getParameter("itemId");
                if (itemIdParam == null || itemIdParam.isEmpty()) {
                    response.sendRedirect("dashboard");
                    return;
                }
                
                int itemId = Integer.parseInt(itemIdParam);
                Item item = itemDAO.getItemById(itemId);
                List<Section> sections = sectionDAO.getAllSections();
                
                if (item == null) {
                    response.sendRedirect("dashboard");
                    return;
                }
                
                request.setAttribute("item", item);
                request.setAttribute("sections", sections);
                request.getRequestDispatcher("/WEB-INF/view/editItemForm.jsp").forward(request, response);
                
            } else if ("delete".equals(action)) {
                // Delete item
                String itemIdParam = request.getParameter("itemId");
                if (itemIdParam == null || itemIdParam.isEmpty()) {
                    response.sendRedirect("dashboard");
                    return;
                }
                
                int itemId = Integer.parseInt(itemIdParam);
                itemDAO.deleteItem(itemId);
                response.sendRedirect("dashboard?itemDeleted=1");
                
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
            ItemDAO dao = new ItemDAO(conn);
            
            if ("add".equals(action)) {
                // Create new item
                String name = request.getParameter("name");
                String tabSnippet = request.getParameter("tabSnippet");
                String notes = request.getParameter("notes");
                String sectionIdParam = request.getParameter("sectionId");
                
                if (name == null || name.trim().isEmpty() || sectionIdParam == null) {
                    response.sendRedirect("dashboard?error=1");
                    return;
                }
                
                Item item = new Item();
                item.setName(name.trim());
                item.setTabSnippet(tabSnippet);
                item.setNotes(notes);
                item.setSectionSectionId(Integer.parseInt(sectionIdParam));
                
                boolean success = dao.addItem(item);
                
                if (success) {
                    response.sendRedirect("dashboard?itemAdded=1");
                } else {
                    response.sendRedirect("dashboard?error=1");
                }
                
            } else if ("edit".equals(action)) {
                // Update existing item
                String itemIdParam = request.getParameter("itemId");
                String name = request.getParameter("name");
                String tabSnippet = request.getParameter("tabSnippet");
                String notes = request.getParameter("notes");
                String sectionIdParam = request.getParameter("sectionId");
                
                if (itemIdParam == null || name == null || name.trim().isEmpty()) {
                    response.sendRedirect("dashboard");
                    return;
                }
                
                int itemId = Integer.parseInt(itemIdParam);
                
                Item item = new Item();
                item.setItemId(itemId);
                item.setName(name.trim());
                item.setTabSnippet(tabSnippet);
                item.setNotes(notes);
                item.setSectionSectionId(Integer.parseInt(sectionIdParam));
                
                boolean success = dao.updateItem(item);
                
                if (success) {
                    response.sendRedirect("dashboard?itemUpdated=1");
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
} // ✅ Added missing closing brace for the class