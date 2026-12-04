package com.campusly.servlet;

import com.campusly.dao.AdminDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/admin/login")
public class AdminLoginServlet extends HttpServlet {

    private AdminDAO adminDAO;

    @Override
    public void init() throws ServletException {
        adminDAO = new AdminDAO();
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null
                || email.isBlank() || password.isBlank()) {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/login.jsp?error=empty"
            );
            return;
        }

        email = email.trim().toLowerCase();

        boolean valid = adminDAO.authenticateAdmin(
            email, password
        );

        if (valid) {

            // Start a fresh session after successful authentication
            HttpSession oldSession = request.getSession(false);

            if (oldSession != null) {
                oldSession.invalidate();
            }

            HttpSession session = request.getSession(true);

            session.setAttribute("adminEmail", email);
            session.setAttribute("role", "ADMIN");

            request.changeSessionId();

            response.sendRedirect(
                request.getContextPath()
                + "/admin/dashboard"
            );

        } else {

            response.sendRedirect(
                request.getContextPath()
                + "/admin/login.jsp?error=invalid"
            );
        }
    }
}
