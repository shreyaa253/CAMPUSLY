package com.campusly.dao;

import com.campusly.model.Course;
import com.campusly.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CourseDAO {

    // 1. Display all available courses
    public List<Course> getAllCourses() {

        List<Course> courses = new ArrayList<>();

        String sql = "SELECT * FROM courses ORDER BY name ASC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                courses.add(mapCourse(rs));
            }

        } catch (SQLException e) {
            System.out.println("Error fetching courses: "
                               + e.getMessage());
        }

        return courses;
    }

    // 2. Search courses by name or instructor
    public List<Course> searchCourses(String keyword) {

        List<Course> courses = new ArrayList<>();

        String sql = "SELECT * FROM courses "
                   + "WHERE name LIKE ? OR instructor LIKE ? "
                   + "ORDER BY name ASC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            String searchValue = "%" + keyword + "%";

            ps.setString(1, searchValue);
            ps.setString(2, searchValue);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    courses.add(mapCourse(rs));
                }
            }

        } catch (SQLException e) {
            System.out.println("Course search failed: "
                               + e.getMessage());
        }

        return courses;
    }

    // 3. Find a course using its ID
    public Course getCourseById(int id) {

        String sql = "SELECT * FROM courses WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapCourse(rs);
                }
            }

        } catch (SQLException e) {
            System.out.println("Course lookup failed: "
                               + e.getMessage());
        }

        return null;
    }

    // 4. Add a new course
    public boolean addCourse(Course course) {

        String sql = "INSERT INTO courses "
                   + "(name, instructor, duration, category, "
                   + "description, total_seats, available_seats) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, course.getName());
            ps.setString(2, course.getInstructor());
            ps.setString(3, course.getDuration());
            ps.setString(4, course.getCategory());
            ps.setString(5, course.getDescription());
            ps.setInt(6, course.getTotalSeats());
            ps.setInt(7, course.getAvailableSeats());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.out.println("Adding course failed: "
                               + e.getMessage());
            return false;
        }
    }

    // 5. Update an existing course
    public boolean updateCourse(Course course) {

        String sql = "UPDATE courses SET name = ?, "
                   + "instructor = ?, duration = ?, "
                   + "category = ?, description = ?, "
                   + "total_seats = ?, available_seats = ? "
                   + "WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, course.getName());
            ps.setString(2, course.getInstructor());
            ps.setString(3, course.getDuration());
            ps.setString(4, course.getCategory());
            ps.setString(5, course.getDescription());
            ps.setInt(6, course.getTotalSeats());
            ps.setInt(7, course.getAvailableSeats());
            ps.setInt(8, course.getId());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.out.println("Updating course failed: "
                               + e.getMessage());
            return false;
        }
    }

    // 6. Delete a course only if it has no registrations
    public boolean deleteCourse(int id) {

        String sql = "DELETE FROM courses "
                   + "WHERE id = ? "
                   + "AND NOT EXISTS "
                   + "(SELECT 1 FROM registrations WHERE course_id = ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.setInt(2, id);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.out.println("Deleting course failed: "
                               + e.getMessage());
            return false;
        }
    }

    // 7. Convert database row into Course object
    private Course mapCourse(ResultSet rs) throws SQLException {

        Course course = new Course();

        course.setId(rs.getInt("id"));
        course.setName(rs.getString("name"));
        course.setInstructor(rs.getString("instructor"));
        course.setDuration(rs.getString("duration"));
        course.setCategory(rs.getString("category"));
        course.setDescription(rs.getString("description"));
        course.setTotalSeats(rs.getInt("total_seats"));
        course.setAvailableSeats(rs.getInt("available_seats"));

        return course;
    }
}
