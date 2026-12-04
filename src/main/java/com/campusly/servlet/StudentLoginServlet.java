package com.campusly.servlet;

import com.campusly.dao.StudentDAO;
import com.campusly.model.Student;
import com.campusly.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/login")
public class StudentLoginServlet extends HttpServlet {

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

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null
                || email.isBlank() || password.isBlank()) {

            response.sendRedirect(
                request.getContextPath()
                + "/login.jsp?error=empty"
            );
            return;
        }

        email = email.trim().toLowerCase();

        // Retrieve student using email
        Student student = studentDAO.getStudentByEmail(email);

        // Verify entered password against stored hash
        if (student != null
                && PasswordUtil.verifyPassword(
                    password, student.getPasswordHash())) {

            // Create a new session after successful login
            HttpSession session = request.getSession(true);

            session.setAttribute("studentId", student.getId());
            session.setAttribute("studentName", student.getName());
            session.setAttribute("studentEmail", student.getEmail());
            session.setAttribute("role", "STUDENT");

            // Prevent session fixation
            request.changeSessionId();

            response.sendRedirect(
                request.getContextPath()
                + "/student/dashboard"
            );

        } else {

            response.sendRedirect(
                request.getContextPath()
                + "/login.jsp?error=invalid"
            );
        }
    }
}
