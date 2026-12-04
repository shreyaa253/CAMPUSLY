package com.campusly.servlet;

import com.campusly.service.RegistrationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/enroll")
public class EnrollmentServlet extends HttpServlet {

    private RegistrationService registrationService;

    @Override
    public void init() throws ServletException {
        registrationService = new RegistrationService();
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        // Check student login
        if (session == null
                || session.getAttribute("studentId") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        // Get logged-in student ID
        int studentId =
            (Integer) session.getAttribute("studentId");

        // Get selected course ID
        String courseIdValue =
            request.getParameter("courseId");

        if (courseIdValue == null
                || !courseIdValue.matches("[0-9]+")) {

            response.sendRedirect(
                request.getContextPath()
                + "/courses?status=invalid"
            );
            return;
        }

        int courseId = Integer.parseInt(courseIdValue);

        // Perform enrollment
        boolean enrolled =
            registrationService.enrollStudent(
                studentId, courseId
            );

        if (enrolled) {

            response.sendRedirect(
                request.getContextPath()
                + "/student/dashboard?status=success"
            );

        } else {

            response.sendRedirect(
                request.getContextPath()
                + "/courses?status=failed"
            );
        }
    }
}
