package com.campusly.servlet;

import com.campusly.model.Course;
import com.campusly.service.CourseService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/courses")
public class CourseListServlet extends HttpServlet {

    private CourseService courseService;

    @Override
    public void init() throws ServletException {
        courseService = new CourseService();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String keyword = request.getParameter("search");
        String category = request.getParameter("category");
        String sort = request.getParameter("sort");

        List<Course> courses;

        // 1. Search courses
        if (keyword != null && !keyword.trim().isEmpty()) {

            courses = courseService.searchCourses(keyword.trim());

        }
        // 2. Filter courses by category
        else if (category != null
                && !category.trim().isEmpty()
                && !category.equalsIgnoreCase("all")) {

            courses = courseService.getCoursesByCategory(category);

        }
        // 3. Sort courses
        else if ("name".equalsIgnoreCase(sort)) {

            courses = courseService.sortCoursesByName();

        } else if ("seats".equalsIgnoreCase(sort)) {

            courses = courseService.sortCoursesBySeats();

        }
        // 4. Display all courses
        else {

            courses = courseService.getAllCourses();
        }

        // Get course categories for filter dropdown
        request.setAttribute(
            "categories",
            courseService.getAllCategories()
        );

        // Send data to JSP
        request.setAttribute("courses", courses);
        request.setAttribute("totalCourses", courses.size());

        // Preserve selected search/filter values
        request.setAttribute("selectedSearch", keyword);
        request.setAttribute("selectedCategory", category);
        request.setAttribute("selectedSort", sort);

        request.getRequestDispatcher("/courses.jsp")
               .forward(request, response);
    }
}
