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
import cheatsheet.persistance.UserDAO;
import cheatsheet.persistance.DBConnection;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public LoginServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (request.getParameter("error") != null) {
            request.setAttribute("errorMessage", "Invalid email or password.");
        }
        request.getRequestDispatcher("/WEB-INF/view/login.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            Connection conn = DBConnection.getConnection();
            UserDAO dao = new UserDAO(conn);

            String email = request.getParameter("email");
            String password = request.getParameter("password");

            User user = dao.login(email, password);

            if (user != null) {
                HttpSession session = request.getSession();
                session.setAttribute("user", user);

                if ("admin".equals(user.getRole())) {
                    response.sendRedirect("dashboard");
                } else {
                    response.sendRedirect("home");
                }
            } else {
                response.sendRedirect("login?error=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login?error=1");
        }
    }
}