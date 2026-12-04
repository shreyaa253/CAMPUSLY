package com.campusly.servlet;

import com.campusly.model.Course;
import com.campusly.model.Registration;
import com.campusly.service.CourseService;
import com.campusly.service.RegistrationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/student/dashboard")
public class StudentDashboardServlet extends HttpServlet {

    private CourseService courseService;
    private RegistrationService registrationService;

    @Override
    public void init() throws ServletException {
        courseService = new CourseService();
        registrationService = new RegistrationService();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check whether student is logged in
        if (session == null
                || session.getAttribute("studentId") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        int studentId = (Integer) session.getAttribute("studentId");

        // Fetch student's registrations
        List<Registration> registrations =
            registrationService.getStudentRegistrations(studentId);

        // Fetch available courses
        List<Course> availableCourses =
            courseService.getAvailableCourses();

        request.setAttribute("registrations", registrations);
        request.setAttribute("availableCourses", availableCourses);
        request.setAttribute("registrationCount", registrations.size());

        request.getRequestDispatcher("/student/dashboard.jsp")
               .forward(request, response);
    }
}
