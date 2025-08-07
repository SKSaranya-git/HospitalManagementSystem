package dao;

import model.Nurse;
import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class NurseDAO {
    private Connection connection;
    
    public NurseDAO() throws SQLException {
        connection = DBConnection.getConnection();
    }
    
    // Check if phone exists (for another nurse)
    public boolean isPhoneExistsForOtherNurse(String phone, int excludeNurseId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM nurses WHERE phone = ? AND id != ?";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, phone);
            statement.setInt(2, excludeNurseId);
            try (ResultSet rs = statement.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }
        return false;
    }
    
    // Create
    public boolean addNurse(Nurse nurse) throws SQLException {
        // Check if phone already exists
        String checkSql = "SELECT COUNT(*) FROM nurses WHERE phone = ?";
        try (PreparedStatement checkStmt = connection.prepareStatement(checkSql)) {
            checkStmt.setString(1, nurse.getPhone());
            try (ResultSet rs = checkStmt.executeQuery()) {
                if (rs.next() && rs.getInt(1) > 0) {
                    throw new SQLException("Phone number already exists");
                }
            }
        }
        
        String sql = "INSERT INTO nurses (name, phone, email) VALUES (?, ?, ?)";
        try (PreparedStatement statement = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            statement.setString(1, nurse.getName());
            statement.setString(2, nurse.getPhone());
            statement.setString(3, nurse.getEmail());
            
            int affectedRows = statement.executeUpdate();
            if (affectedRows == 0) {
                return false;
            }
            
            try (ResultSet generatedKeys = statement.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    nurse.setId(generatedKeys.getInt(1));
                }
            }
            return true;
        }
    }
    
    // Read All
    public List<Nurse> getAllNurses() throws SQLException {
        List<Nurse> nurses = new ArrayList<>();
        String sql = "SELECT * FROM nurses";
        try (Statement statement = connection.createStatement();
             ResultSet rs = statement.executeQuery(sql)) {
            while (rs.next()) {
                nurses.add(new Nurse(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getString("phone"),
                    rs.getString("email")
                ));
            }
        }
        return nurses;
    }
    
    // Read Single
    public Nurse getNurseById(int id) throws SQLException {
        String sql = "SELECT * FROM nurses WHERE id = ?";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, id);
            try (ResultSet rs = statement.executeQuery()) {
                if (rs.next()) {
                    return new Nurse(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("phone"),
                        rs.getString("email")
                    );
                }
            }
        }
        return null;
    }
    
    // Update
    public boolean updateNurse(Nurse nurse) throws SQLException {
        // Check if phone exists for other nurses
        if (isPhoneExistsForOtherNurse(nurse.getPhone(), nurse.getId())) {
            throw new SQLException("Phone number already exists for another nurse");
        }
        
        String sql = "UPDATE nurses SET name=?, phone=?, email=? WHERE id=?";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, nurse.getName());
            statement.setString(2, nurse.getPhone());
            statement.setString(3, nurse.getEmail());
            statement.setInt(4, nurse.getId());
            
            return statement.executeUpdate() > 0;
        }
    }
    
    // Delete
    public boolean deleteNurse(int id) throws SQLException {
        String sql = "DELETE FROM nurses WHERE id=?";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, id);
            return statement.executeUpdate() > 0;
        }
    }
}