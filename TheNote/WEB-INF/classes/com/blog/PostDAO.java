package com.blog;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
public class PostDAO {
    public void createTableIfNotExists() throws SQLException {
        String sql = "CREATE TABLE IF NOT EXISTS posts (id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT NOT NULL, content TEXT NOT NULL, created_at DATETIME DEFAULT CURRENT_TIMESTAMP)";
        try (Connection c = DBUtil.getConnection(); Statement s = c.createStatement()){s.execute(sql);}
    }
    public int createPost(String title, String content) throws SQLException {
        String sql="INSERT INTO posts(title,content) VALUES(?,?)";
        try (Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)){
            ps.setString(1,title);ps.setString(2,content);ps.executeUpdate();
            try(ResultSet rs=ps.getGeneratedKeys()){ if(rs.next()) return rs.getInt(1); }
        }
        return -1;
    }
    public List<Post> getAllPosts(String q) throws SQLException {
        List<Post> list=new ArrayList<>();
        String sql;
        if (q!=null && !q.trim().isEmpty()) {
            sql = "SELECT id,title,content,created_at FROM posts WHERE title LIKE ? OR content LIKE ? ORDER BY created_at DESC";
        } else {
            sql = "SELECT id,title,content,created_at FROM posts ORDER BY created_at DESC";
        }
        try (Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){
            if (q!=null && !q.trim().isEmpty()){ String like="%"+q+"%"; ps.setString(1,like); ps.setString(2,like); }
            try(ResultSet rs=ps.executeQuery()){
                while(rs.next()){
                    list.add(new Post(rs.getInt("id"), rs.getString("title"), rs.getString("content"), rs.getString("created_at")));
                }
            }
        }
        return list;
    }
    public Post getPostById(int id) throws SQLException {
        String sql="SELECT id,title,content,created_at FROM posts WHERE id=?";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){ ps.setInt(1,id);
            try(ResultSet rs=ps.executeQuery()){ if(rs.next()) return new Post(rs.getInt("id"), rs.getString("title"), rs.getString("content"), rs.getString("created_at")); }
        }
        return null;
    }
    public boolean updatePost(int id, String title, String content) throws SQLException {
        String sql="UPDATE posts SET title=?, content=? WHERE id=?";
        try (Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){ ps.setString(1,title); ps.setString(2,content); ps.setInt(3,id); return ps.executeUpdate()>0; }
    }
    public boolean deletePost(int id) throws SQLException { String sql="DELETE FROM posts WHERE id=?"; try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){ ps.setInt(1,id); return ps.executeUpdate()>0; } }
    public int deleteAll() throws SQLException { String sql="DELETE FROM posts"; try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){ return ps.executeUpdate(); } }
}
