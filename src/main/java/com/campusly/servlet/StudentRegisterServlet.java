package com.campusly.servlet;

import com.campusly.dao.StudentDAO;
import com.campusly.model.Student;
import com.campusly.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/register")
public class StudentRegisterServlet extends HttpServlet {

    private StudentDAO studentDAO;

    @Override
    public void init() throws ServletException {
        studentDAO = new StudentDAO();
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String mobile = request.getParameter("mobile");

        // Basic input validation
        if (name == null || email == null
                || password == null || mobile == null
                || name.isBlank() || email.isBlank()
                || password.isBlank() || mobile.isBlank()) {

            response.sendRedirect(
                request.getContextPath()
                + "/register.jsp?error=empty"
            );
            return;
        }

        name = name.trim();
        email = email.trim().toLowerCase();
        mobile = mobile.trim();

        if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            response.sendRedirect(
                request.getContextPath()
                + "/register.jsp?error=email"
            );
            return;
        }

        if (password.length() < 8) {
            response.sendRedirect(
                request.getContextPath()
                + "/register.jsp?error=password"
            );
            return;
        }

        if (!mobile.matches("[0-9]{10,15}")) {
            response.sendRedirect(
                request.getContextPath()
                + "/register.jsp?error=mobile"
            );
            return;
        }

        // Check for an existing email
        if (studentDAO.emailExists(email)) {
            response.sendRedirect(
                request.getContextPath()
                + "/register.jsp?error=exists"
            );
            return;
        }

        // Hash password before storing it
        String passwordHash =
            PasswordUtil.hashPassword(password);

        Student student = new Student(
            0,
            name,
            email,
            passwordHash,
            mobile
        );

        boolean registered =
            studentDAO.registerStudent(student);

        if (registered) {

            response.sendRedirect(
                request.getContextPath()
                + "/login.jsp?success=registered"
            );

        } else {

            response.sendRedirect(
                request.getContextPath()
                + "/register.jsp?error=failed"
            );
        }
    }
}
