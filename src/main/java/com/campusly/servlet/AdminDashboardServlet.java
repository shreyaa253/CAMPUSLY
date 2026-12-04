package com.campusly.servlet;

import com.campusly.dao.CourseDAO;
import com.campusly.service.RegistrationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

import com.campusly.model.Course;
import com.campusly.model.Registration;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    private CourseDAO courseDAO;
    private RegistrationService registrationService;

    @Override
    public void init() throws ServletException {
        courseDAO = new CourseDAO();
        registrationService = new RegistrationService();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null
                || !"ADMIN".equals(session.getAttribute("role"))) {

            response.sendRedirect(
                request.getContextPath() + "/admin/login.jsp"
            );
            return;
        }

        List<Course> courses = courseDAO.getAllCourses();
        List<Registration> registrations =
            registrationService.getLatestRegistrations();

        long availableCourses = courses.stream()
            .filter(course -> course.getAvailableSeats() > 0)
            .count();

        request.setAttribute("courses", courses);
        request.setAttribute("registrations", registrations);
        request.setAttribute("totalCourses", courses.size());
        request.setAttribute("totalRegistrations", registrations.size());
        request.setAttribute("availableCourses", availableCourses);

        request.getRequestDispatcher("/admin/dashboard.jsp")
               .forward(request, response);
    }
}
