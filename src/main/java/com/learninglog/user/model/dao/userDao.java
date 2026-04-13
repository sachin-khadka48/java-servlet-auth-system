package com.learninglog.user.model.dao;

import com.learninglog.topic.Topic;
import com.learninglog.user.model.user;
import com.learninglog.utils.DbConnection;

import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

public class userDao {
    public boolean insertUser ( user user){
        String query = "INSERT INTO `user` (name, email, password) VALUES (?, ?, ?)";
        try(Connection conn = DbConnection.getConnection();
            PreparedStatement st= conn.prepareStatement(query)) {
            st.setString(1, user.getName());
            st.setString(2,user.getEmail());
            st.setString(3,user.getPassword());
            int rowsInserted = st.executeUpdate();
            if(rowsInserted > 0) {
                return true;
            }
            else{
                return false;
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }



    }

    public boolean insertTopic(String topicName, int userId, Timestamp createdAt) {
        try (Connection conn = DbConnection.getConnection()) {
            boolean hasUserIdColumn = hasTopicUserIdColumn(conn);
            String query = hasUserIdColumn
                    ? "INSERT INTO `topic` (name, user_id, created_at) VALUES (?, ?, ?)"
                    : "INSERT INTO `topic` (name, created_at) VALUES (?, ?)";

            try (PreparedStatement st = conn.prepareStatement(query)) {
                st.setString(1, topicName);
                if (hasUserIdColumn) {
                    st.setInt(2, userId);
                    st.setTimestamp(3, createdAt);
                } else {
                    st.setTimestamp(2, createdAt);
                }
                return st.executeUpdate() > 0;
            }
        } catch (SQLException e) {
            throw new RuntimeException("Unable to insert topic: " + e.getMessage(), e);
        }
    }

    public static List<Topic> fetchTopics() {
        List<Topic> topics = new ArrayList<>();
        try (Connection conn = DbConnection.getConnection()) {
            boolean hasUserIdColumn = hasTopicUserIdColumn(conn);
            String query = hasUserIdColumn
                    ? "SELECT id, name, user_id, created_at FROM `topic` ORDER BY created_at DESC"
                    : "SELECT id, name, created_at FROM `topic` ORDER BY created_at DESC";

            try (PreparedStatement st = conn.prepareStatement(query);
                 ResultSet rs = st.executeQuery()) {
                while (rs.next()) {
                    Topic topic = new Topic(
                            rs.getTimestamp("created_at"),
                            hasUserIdColumn ? rs.getInt("user_id") : 0,
                            rs.getString("name"),
                            rs.getInt("id")
                    );
                    topics.add(topic);
                }
                return topics;
            }
        } catch (SQLException e) {
            throw new RuntimeException("Unable to fetch topics: " + e.getMessage(), e);
        }
    }

    private static boolean hasTopicUserIdColumn(Connection conn) throws SQLException {
        DatabaseMetaData metaData = conn.getMetaData();
        try (ResultSet columns = metaData.getColumns(conn.getCatalog(), null, "topic", null)) {
            while (columns.next()) {
                if ("user_id".equalsIgnoreCase(columns.getString("COLUMN_NAME"))) {
                    return true;
                }
            }
        }
        return false;
    }

    public user findByEmailAndPassword(String email, String password) {
        String query = "SELECT id, name, email, password FROM `user` WHERE email = ? AND password = ? LIMIT 1";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement st = conn.prepareStatement(query)) {
            st.setString(1, email);
            st.setString(2, password);
            try (ResultSet rs = st.executeQuery()) {
                if (rs.next()) {
                    return new user(
                            rs.getInt("id"),
                            rs.getString("name"),
                            rs.getString("email"),
                            rs.getString("password")
                    );
                }
            }
            return null;
        } catch (SQLException e) {
            throw new RuntimeException("Unable to login: " + e.getMessage(), e);
        }
    }
}
