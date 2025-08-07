package model;

public class DoctorPatientRelationship {
    private int id;
    private int doctorId;
    private int patientId;
    
    public DoctorPatientRelationship() {}
    
    public DoctorPatientRelationship(int id, int doctorId, int patientId) {
        this.id = id;
        this.doctorId = doctorId;
        this.patientId = patientId;
    }
    
    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getDoctorId() { return doctorId; }
    public void setDoctorId(int doctorId) { this.doctorId = doctorId; }
    public int getPatientId() { return patientId; }
    public void setPatientId(int patientId) { this.patientId = patientId; }
}