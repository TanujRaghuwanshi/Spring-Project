package db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

public class ContentDao {
    public boolean addContent(String category, String title, String embedCode) {
        boolean status = false;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/learning?useSSL=false&serverTimezone=UTC", "root", "root");
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO youtube_content(category, title, embed_code) VALUES (?, ?, ?)");
            ps.setString(1, category);
            ps.setString(2, title);
            ps.setString(3, embedCode);
            int i = ps.executeUpdate();
            if (i > 0) {
                status = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    public java.util.List<Content> getContentByCategory(String category) {
        java.util.List<Content> list = new java.util.ArrayList<>();
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/learning?useSSL=false&serverTimezone=UTC", "root", "root");
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM youtube_content WHERE category = ? ORDER BY created_at DESC");
            ps.setString(1, category);
            java.sql.ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Content c = new Content();
                c.setId(rs.getInt("id"));
                c.setCategory(rs.getString("category"));
                c.setTitle(rs.getString("title"));
                c.setEmbedCode(rs.getString("embed_code"));
                list.add(c);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
