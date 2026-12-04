package com.campusly.servlet;

import com.campusly.dao.CourseDAO;
import com.campusly.dao.RegistrationDAO;
import com.campusly.model.Course;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/admin/manage-course")
public class AdminCourseServlet extends HttpServlet {

    private CourseDAO courseDAO;
    private RegistrationDAO registrationDAO;

    @Override
    public void init() throws ServletException {
        courseDAO = new CourseDAO();
        registrationDAO = new RegistrationDAO();
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        if (session == null
                || !"ADMIN".equals(session.getAttribute("role"))) {

            response.sendRedirect(
                request.getContextPath() + "/admin/login.jsp"
            );
            return;
        }

        String action = request.getParameter("action");

        try {

            if ("add".equalsIgnoreCase(action)) {
                addCourse(request, response);

            } else if ("update".equalsIgnoreCase(action)) {
                updateCourse(request, response);

            } else if ("delete".equalsIgnoreCase(action)) {
                deleteCourse(request, response);

            } else {
                redirect(response, request, "invalid");
            }

        } catch (NumberFormatException e) {

            redirect(response, request, "invalid");

        }
    }

    // Add a new course
    private void addCourse(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        String name = request.getParameter("name");
        String instructor = request.getParameter("instructor");
        String duration = request.getParameter("duration");
        String category = request.getParameter("category");
        String description = request.getParameter("description");

        int totalSeats = Integer.parseInt(
            request.getParameter("totalSeats")
        );

        if (isBlank(name) || isBlank(instructor)
                || isBlank(duration) || isBlank(category)
                || totalSeats <= 0) {

            redirect(response, request, "invalid");
            return;
        }

        Course course = new Course();

        course.setName(name.trim());
        course.setInstructor(instructor.trim());
        course.setDuration(duration.trim());
        course.setCategory(category.trim());
        course.setDescription(description);
        course.setTotalSeats(totalSeats);
        course.setAvailableSeats(totalSeats);

        boolean added = courseDAO.addCourse(course);

        redirect(response, request,
                 added ? "added" : "failed");
    }

    // Update an existing course
    private void updateCourse(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        int courseId = Integer.parseInt(
            request.getParameter("courseId")
        );

        int totalSeats = Integer.parseInt(
            request.getParameter("totalSeats")
        );

        Course course = courseDAO.getCourseById(courseId);

        if (course == null || totalSeats <= 0) {
            redirect(response, request, "invalid");
            return;
        }

        // Preserve seats already occupied by students
        int enrolledCount =
            registrationDAO.getRegistrationCount(courseId);

        if (totalSeats < enrolledCount) {
            redirect(response, request, "seats");
            return;
        }

        String name = request.getParameter("name");
        String instructor = request.getParameter("instructor");
        String duration = request.getParameter("duration");
        String category = request.getParameter("category");

        if (isBlank(name) || isBlank(instructor)
                || isBlank(duration) || isBlank(category)) {

            redirect(response, request, "invalid");
            return;
        }

        course.setName(name.trim());
        course.setInstructor(instructor.trim());
        course.setDuration(duration.trim());
        course.setCategory(category.trim());
        course.setDescription(
            request.getParameter("description")
        );
        course.setTotalSeats(totalSeats);
        course.setAvailableSeats(totalSeats - enrolledCount);

        boolean updated = courseDAO.updateCourse(course);

        redirect(response, request,
                 updated ? "updated" : "failed");
    }

    // Delete a course
    private void deleteCourse(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        int courseId = Integer.parseInt(
            request.getParameter("courseId")
        );

        boolean deleted = courseDAO.deleteCourse(courseId);

        redirect(response, request,
                 deleted ? "deleted" : "cannotdelete");
    }

    // Check empty or null values
    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }

    // Redirect to admin course page with status
    private void redirect(
            HttpServletResponse response,
            HttpServletRequest request,
            String status)
            throws IOException {

        response.sendRedirect(
            request.getContextPath()
            + "/admin/courses?status=" + status
        );
    }
}
