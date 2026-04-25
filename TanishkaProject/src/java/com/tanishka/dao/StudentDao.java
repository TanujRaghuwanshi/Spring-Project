package com.tanishka.dao;

import com.tanishka.model.Student;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class StudentDao {

    public List<Student> getAllStudents() {
        List<Student> students = new ArrayList<>();
        String query = "SELECT * FROM students ORDER BY id DESC";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(query)) {

            ResultSet rs = preparedStatement.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("id");
                String firstName = rs.getString("first_name");
                String lastName = rs.getString("last_name");
                String email = rs.getString("email");
                String course = rs.getString("course");
                Date enrollmentDate = rs.getDate("enrollment_date");

                students.add(new Student(id, firstName, lastName, email, course, enrollmentDate));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return students;
    }

    public boolean addStudent(Student student) {
        boolean isSuccess = false;
        String query = "INSERT INTO students (first_name, last_name, email, course, enrollment_date) VALUES (?, ?, ?, ?, ?)";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(query)) {

            preparedStatement.setString(1, student.getFirstName());
            preparedStatement.setString(2, student.getLastName());
            preparedStatement.setString(3, student.getEmail());
            preparedStatement.setString(4, student.getCourse());
            preparedStatement.setDate(5, student.getEnrollmentDate());

            int result = preparedStatement.executeUpdate();
            isSuccess = result > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    public Student getStudentById(int id) {
        Student student = null;
        String query = "SELECT * FROM students WHERE id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(query)) {

            preparedStatement.setInt(1, id);
            ResultSet rs = preparedStatement.executeQuery();

            if (rs.next()) {
                String firstName = rs.getString("first_name");
                String lastName = rs.getString("last_name");
                String email = rs.getString("email");
                String course = rs.getString("course");
                Date enrollmentDate = rs.getDate("enrollment_date");

                student = new Student(id, firstName, lastName, email, course, enrollmentDate);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return student;
    }

    public boolean updateStudent(Student student) {
        boolean isSuccess = false;
        String query = "UPDATE students SET first_name = ?, last_name = ?, email = ?, course = ?, enrollment_date = ? WHERE id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(query)) {

            preparedStatement.setString(1, student.getFirstName());
            preparedStatement.setString(2, student.getLastName());
            preparedStatement.setString(3, student.getEmail());
            preparedStatement.setString(4, student.getCourse());
            preparedStatement.setDate(5, student.getEnrollmentDate());
            preparedStatement.setInt(6, student.getId());

            int result = preparedStatement.executeUpdate();
            isSuccess = result > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    public boolean deleteStudent(int id) {
        boolean isSuccess = false;
        String query = "DELETE FROM students WHERE id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(query)) {

            preparedStatement.setInt(1, id);

            int result = preparedStatement.executeUpdate();
            isSuccess = result > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return isSuccess;
    }
}
