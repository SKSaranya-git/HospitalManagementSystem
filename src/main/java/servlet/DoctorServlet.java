package servlet;

import dao.DoctorDAO;
import model.Doctor;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/doctor/*")
public class DoctorServlet extends HttpServlet {
    private DoctorDAO doctorDAO;
    
    public void init() {
        try {
            doctorDAO = new DoctorDAO();
        } catch (SQLException e) {
            throw new RuntimeException("Failed to initialize DoctorDAO", e);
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
                    insertDoctor(request, response);
                    break;
                case "delete":
                    deleteDoctor(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "update":
                    updateDoctor(request, response);
                    break;
                case "list":
                default:
                    listDoctors(request, response);
                    break;
            }
        } catch (SQLException ex) {
            handleDatabaseError(request, response, ex);
        }
    }

    private void handleDatabaseError(HttpServletRequest request, HttpServletResponse response, 
                                   SQLException ex) throws ServletException, IOException {
        String errorMessage = "Database error occurred";
        if (ex.getMessage().contains("Phone number already exists")) {
            errorMessage = "Phone number already exists for another doctor";
        }
        request.setAttribute("error", errorMessage);
        
        if (request.getParameter("action") != null && 
            (request.getParameter("action").equals("insert") || 
             request.getParameter("action").equals("update"))) {
            Doctor doctor = new Doctor();
            doctor.setName(request.getParameter("name"));
            doctor.setSpecialization(request.getParameter("specialization"));
            doctor.setPhone(request.getParameter("phone"));
            doctor.setEmail(request.getParameter("email"));
            if (request.getParameter("id") != null) {
                doctor.setId(Integer.parseInt(request.getParameter("id")));
            }
            request.setAttribute("doctor", doctor);
            request.getRequestDispatcher("/doctorForm.jsp").forward(request, response);
        } else {
            try {
                listDoctors(request, response);
            } catch (SQLException e) {
                throw new ServletException(e);
            }
        }
    }
    
    private void listDoctors(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        List<Doctor> doctors = doctorDAO.getAllDoctors();
        request.setAttribute("doctors", doctors);
        request.getRequestDispatcher("/doctorList.jsp").forward(request, response);
    }
    
    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("doctor", new Doctor());
        request.getRequestDispatcher("/doctorForm.jsp").forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Doctor doctor = doctorDAO.getDoctorById(id);
        request.setAttribute("doctor", doctor);
        request.getRequestDispatcher("/doctorForm.jsp").forward(request, response);
    }
    
    private void insertDoctor(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        Doctor doctor = new Doctor();
        doctor.setName(request.getParameter("name"));
        doctor.setSpecialization(request.getParameter("specialization"));
        doctor.setPhone(request.getParameter("phone"));
        doctor.setEmail(request.getParameter("email"));
        
        try {
            boolean success = doctorDAO.addDoctor(doctor);
            if (success) {
                response.sendRedirect(request.getContextPath() + "/doctor?action=list");
            } else {
                request.setAttribute("error", "Failed to add doctor");
                request.setAttribute("doctor", doctor);
                request.getRequestDispatcher("/doctorForm.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            throw e;
        }
    }
    
    private void updateDoctor(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Doctor doctor = new Doctor(
            id,
            request.getParameter("name"),
            request.getParameter("specialization"),
            request.getParameter("phone"),
            request.getParameter("email")
        );
        
        try {
            boolean success = doctorDAO.updateDoctor(doctor);
            if (success) {
                response.sendRedirect(request.getContextPath() + "/doctor?action=list");
            } else {
                request.setAttribute("error", "Failed to update doctor");
                request.setAttribute("doctor", doctor);
                request.getRequestDispatcher("/doctorForm.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            throw e;
        }
    }
    
    private void deleteDoctor(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        doctorDAO.deleteDoctor(id);
        response.sendRedirect(request.getContextPath() + "/doctor?action=list");
    }
}