package com.tanishka.dao;

import com.tanishka.model.User;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDao {
    
    public boolean registerUser(User user) {
        boolean isSuccess = false;
        String query = "INSERT INTO users (username, email, password) VALUES (?, ?, ?)";
        
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(query)) {
            
            preparedStatement.setString(1, user.getUsername());
            preparedStatement.setString(2, user.getEmail());
            preparedStatement.setString(3, user.getPassword()); // In a real app, hash this!
            
            int result = preparedStatement.executeUpdate();
            isSuccess = result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    public User authenticateUser(String username, String password) {
        User user = null;
        String query = "SELECT * FROM users WHERE username = ? AND password = ?";
        
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(query)) {
            
            preparedStatement.setString(1, username);
            preparedStatement.setString(2, password); // In a real app, compare hashes!
            
            ResultSet rs = preparedStatement.executeQuery();
            
            if (rs.next()) {
                user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("password"));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return user;
    }
}
