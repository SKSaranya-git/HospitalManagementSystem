package dao;
import model.Doctor;
import model.Patient;
import util.DBConnection;

import java.io.Console;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PatientDAO {
	 private Connection connection;
	    
	    public PatientDAO() throws SQLException {
	        connection = DBConnection.getConnection();
	    }
    

    // Add a new patient
    public boolean addPatient(Patient patient) throws SQLException {
        String sql = "INSERT INTO patients (first_name, last_name, date_of_birth, gender, phone, email, address, blood_type, allergies, medical_history) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, patient.getFirstName());
            statement.setString(2, patient.getLastName());
            statement.setDate(3, patient.getDateOfBirth());
            statement.setString(4, patient.getGender());
            statement.setString(5, patient.getPhone());
            statement.setString(6, patient.getEmail());
            statement.setString(7, patient.getAddress());
            statement.setString(8, patient.getBloodType());
            statement.setString(9, patient.getAllergies());
            statement.setString(10, patient.getMedicalHistory());
            
            return statement.executeUpdate() > 0;
        }
    }

    // Get all patients
    
    public List<Patient> getAllPatients() throws SQLException {
    	  List<Patient> patients = new ArrayList<>();
        String sql = "SELECT * FROM patients";
        try (Statement statement = connection.createStatement();
             ResultSet rs = statement.executeQuery(sql)) {
            while (rs.next()) {
            	patients.add(new Patient(
            		rs.getInt("patient_id"),
                    rs.getString("first_name"),
                    rs.getString("last_name"),
                    rs.getDate("date_of_birth"),
                    rs.getString("gender"),
                    rs.getString("phone"),
                    rs.getString("email"),
                    rs.getString("address"),
                    rs.getString("blood_type"),
                    rs.getString("allergies"),
                    rs.getString("medical_history")
                ));
            }
        }
        return patients;
    }
    

    // Get patient by ID
    public Patient getPatientById(int id) throws SQLException {
        String sql = "SELECT * FROM patients WHERE patient_id = ?";
        
        
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, id);
            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                     return new Patient(
                    resultSet.getInt("patient_id"),
                    resultSet.getString("first_name"),
                    resultSet.getString("last_name"),
                    resultSet.getDate("date_of_birth"),
                    resultSet.getString("gender"),
                    resultSet.getString("phone"),
                    resultSet.getString("email"),
                    resultSet.getString("address"),
                    resultSet.getString("blood_type"),
                    resultSet.getString("allergies"),
                    resultSet.getString("medical_history")
                    );
                }
            }
        }
        return null;
    }
    

    // Update patient
    public boolean updatePatient(Patient patient) throws SQLException {
        String sql = "UPDATE patients SET first_name = ?, last_name = ?, date_of_birth = ?, gender = ?, phone = ?, email = ?, "
        		+ "address = ?, blood_type = ?, allergies = ?, medical_history = ? WHERE patient_id = ?";
       System.out.println(patient);
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, patient.getFirstName());
            statement.setString(2, patient.getLastName());
            statement.setDate(3, patient.getDateOfBirth());
            statement.setString(4, patient.getGender());
            statement.setString(5, patient.getPhone());
            statement.setString(6, patient.getEmail());
            statement.setString(7, patient.getAddress());
            statement.setString(8, patient.getBloodType());
            statement.setString(9, patient.getAllergies());
            statement.setString(10, patient.getMedicalHistory());
            statement.setInt(11, patient.getPatientId());
            
            System.out.println(sql);
            
            return statement.executeUpdate() > 0;
        }
    }

    // Delete patient
    public boolean deletePatient(int id) throws SQLException {
        String sql = "DELETE FROM patients WHERE patient_id = ?";
        
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, id);
            return statement.executeUpdate() > 0;
        }
    }
}