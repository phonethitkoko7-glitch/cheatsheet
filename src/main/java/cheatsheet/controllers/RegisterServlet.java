package cheatsheet.controllers;

import java.io.IOException;
import java.sql.Connection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import cheatsheet.models.User;
import cheatsheet.persistance.DBConnection;
import cheatsheet.persistance.UserDAO;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public RegisterServlet() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/view/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            Connection conn = DBConnection.getConnection();
            UserDAO dao = new UserDAO(conn);

            User user = new User();
            user.setName(name);
            user.setEmail(email);
            user.setPassword(password); // raw password, DAO will hash
            user.setRole("learner");    // ✅ always assign default role

            if (dao.register(user)) {
                response.sendRedirect("login?registered=1");
            } else {
                response.sendRedirect("register?error=1");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
