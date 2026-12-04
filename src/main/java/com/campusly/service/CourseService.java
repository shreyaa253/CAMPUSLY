package com.campusly.service;

import com.campusly.dao.CourseDAO;
import com.campusly.model.Course;

import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;

public class CourseService {

    private final CourseDAO courseDAO;

    public CourseService() {
        this.courseDAO = new CourseDAO();
    }

    // 1. Get all courses
    public List<Course> getAllCourses() {
        return courseDAO.getAllCourses();
    }

    // 2. Display only courses with available seats
    public List<Course> getAvailableCourses() {

        return courseDAO.getAllCourses()
                .stream()
                .filter(course -> course.getAvailableSeats() > 0)
                .collect(Collectors.toList());
    }

    // 3. Filter courses by category
    public List<Course> getCoursesByCategory(String category) {

        return courseDAO.getAllCourses()
                .stream()
                .filter(course ->
                    course.getCategory() != null
                    && course.getCategory()
                             .equalsIgnoreCase(category))
                .collect(Collectors.toList());
    }

    // 4. Search courses by name or instructor
    public List<Course> searchCourses(String keyword) {

        if (keyword == null || keyword.trim().isEmpty()) {
            return getAllCourses();
        }

        return courseDAO.searchCourses(keyword.trim());
    }

    // 5. Sort courses alphabetically
    public List<Course> sortCoursesByName() {

        return courseDAO.getAllCourses()
                .stream()
                .sorted(Comparator.comparing(
                    Course::getName,
                    String.CASE_INSENSITIVE_ORDER
                ))
                .collect(Collectors.toList());
    }

    // 6. Sort courses by available seats (highest first)
    public List<Course> sortCoursesBySeats() {

        return courseDAO.getAllCourses()
                .stream()
                .sorted(Comparator.comparingInt(
                    Course::getAvailableSeats
                ).reversed())
                .collect(Collectors.toList());
    }

    // 7. Get total number of courses
    public long getTotalCourseCount() {

        return courseDAO.getAllCourses()
                .stream()
                .count();
    }

    // 8. Get number of courses that are full
    public long getFullCourseCount() {

        return courseDAO.getAllCourses()
                .stream()
                .filter(course -> course.getAvailableSeats() == 0)
                .count();
    }

    // 9. Get all available course categories
    public List<String> getAllCategories() {

        return courseDAO.getAllCourses()
                .stream()
                .map(Course::getCategory)
                .filter(category -> category != null)
                .distinct()
                .sorted()
                .collect(Collectors.toList());
    }
}
