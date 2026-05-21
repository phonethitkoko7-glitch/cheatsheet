// cheatsheet/controllers/PrintCheatsheetServlet.java
package cheatsheet.controllers;

import java.io.IOException;
import java.sql.Connection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import cheatsheet.models.UserCheatsheet;
import cheatsheet.persistance.DBConnection;
import cheatsheet.persistance.UserCheatsheetDAO;

@WebServlet("/print-cheatsheet")
public class PrintCheatsheetServlet extends HttpServlet {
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
            
            request.setAttribute("cheatsheet", cheatsheet);
            request.getRequestDispatcher("/WEB-INF/view/print-cheatsheet.jsp").forward(request, response);
            
            conn.close();
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("my-cheatsheets");
        }
    }
}