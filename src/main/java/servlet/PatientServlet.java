package servlet;


import dao.PatientDAO;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import model.Patient;
import java.io.IOException;

import java.sql.Date;
import java.sql.SQLException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.List;

@WebServlet("/patients/*")
public class PatientServlet extends HttpServlet {
    
    private PatientDAO patientDAO;
    public void init() {
        try {
            patientDAO = new PatientDAO();
        } catch (SQLException e) {
            throw new RuntimeException("Failed to initialize PatientDAO", e);
        }
    }
 

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String pathInfo = request.getPathInfo();
        String action = request.getParameter("action");
        
        if (action == null && pathInfo != null) {
            action = pathInfo.substring(1);
        }
        
        if (action == null) {
            action = "list";
        }
        
        
        try {
        	switch (action) {
            case "new":
                showNewForm(request, response);
                break;
            case "insert":
            	insertPatient(request, response);
                break;
            case "delete":
            	deletePatient(request, response);
                break;
            case "edit":
            	showEditForm(request, response);
                break;
            case "update":
            	updatePatient(request, response);
                break;
            case "list":
            default:
            	 listPatients(request, response);
                break;
        }
        }
    catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    private void listPatients(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        List<Patient> patients = patientDAO.getAllPatients();
        request.setAttribute("patients", patients);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/patientList.jsp");
        dispatcher.forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
    	 request.setAttribute("patients", new Patient());
        RequestDispatcher dispatcher = request.getRequestDispatcher("/patientForm.jsp");
        dispatcher.forward(request, response);
    }

    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
  

        
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            // Handle the error - perhaps create a new patient instead of updating
            // Or return an error response
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing patient ID");
            return;
        }
        int id = Integer.parseInt(idParam);
        
        
        Patient existingPatient = patientDAO.getPatientById(id);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/patientForm.jsp");
        request.setAttribute("patient", existingPatient);
        dispatcher.forward(request, response);
    }

    private void insertPatient(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {

//            // Handle date conversion
        	   Patient patient = extractPatientFromRequest(request);
         
            // Save to database
            boolean success = patientDAO.addPatient(patient);
            
            if (success) {
                response.sendRedirect(request.getContextPath() + "/patients/list");
            } else {
                request.setAttribute("error", "Failed to save patient");
                request.getRequestDispatcher("/patientForm.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("/patientForm.jsp").forward(request, response);
        }
    }
    private void updatePatient(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        Patient patient = extractPatientFromRequest(request);
        
      patient.setPatientId(Integer.parseInt(request.getParameter("id")));
        patientDAO.updatePatient(patient);
        response.sendRedirect(request.getContextPath() + "/patients/list");
    }
    private void deletePatient(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        patientDAO.deletePatient(id);
        response.sendRedirect(request.getContextPath() + "/patients/list");
    }

    private Patient extractPatientFromRequest(HttpServletRequest request) {
        Patient patient = new Patient();
        patient.setFirstName(request.getParameter("firstName"));
        patient.setLastName(request.getParameter("lastName"));
        patient.setDateOfBirth(Date.valueOf(request.getParameter("dateOfBirth")));
        patient.setGender(request.getParameter("gender"));
        patient.setPhone(request.getParameter("phone"));
        patient.setEmail(request.getParameter("email"));
        patient.setAddress(request.getParameter("address"));
        patient.setBloodType(request.getParameter("bloodType"));
        patient.setAllergies(request.getParameter("allergies"));
        patient.setMedicalHistory(request.getParameter("medicalHistory"));
        return patient;
    }
}
