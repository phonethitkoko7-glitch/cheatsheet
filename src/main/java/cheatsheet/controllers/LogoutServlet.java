// cheatsheet/controllers/LogoutServlet.java
package cheatsheet.controllers;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Get the current session (don't create a new one if it doesn't exist)
        HttpSession session = request.getSession(false);
        
        // If session exists, invalidate/destroy it
        if (session != null) {
            session.invalidate();
        }
        
        // ✅ OPTION 1: Redirect to landing page (Recommended)
        response.sendRedirect(request.getContextPath() + "/");
        
        
    }
}