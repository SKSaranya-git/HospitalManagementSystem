package servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import dao.NurseDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Nurse;


@WebServlet("/nurse/*")
public class NurseServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private NurseDAO nurseDAO;
    
    public void init() {
        try {
            nurseDAO = new NurseDAO();
        } catch (SQLException e) {
            throw new RuntimeException("Failed to initialize NurseDAO", e);
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        
        try {
            if (action == null) {
                action = "list";
            }
            
            switch (action) {
                case "new":
                    showNewForm(request, response);
                    break;
                case "insert":
                    insertNurse(request, response);
                    break;
                case "delete":
                    deleteNurse(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "update":
                    updateNurse(request, response);
                    break;
                case "list":
                default:
                    listNurses(request, response);
                    break;
            }
        } catch (SQLException ex) {
            handleDatabaseError(request, response, ex);
        } catch (Exception ex) {
            ex.printStackTrace(); // Add this for debugging
            request.setAttribute("error", "An unexpected error occurred: " + ex.getMessage());
            try {
                listNurses(request, response);
            } catch (SQLException e) {
                throw new ServletException(e);
            }
        }
    }
    

    
    private void handleDatabaseError(HttpServletRequest request, HttpServletResponse response, 
                                   SQLException ex) throws ServletException, IOException {
        String errorMessage = "Database error occurred";
        if (ex.getMessage().contains("Phone number already exists")) {
            errorMessage = ex.getMessage();
        }
        request.setAttribute("error", errorMessage);
        
        // Preserve form data if available
        if (request.getParameter("action") != null && 
            (request.getParameter("action").equals("insert") || 
             request.getParameter("action").equals("update"))) {
            Nurse nurse = new Nurse();
            nurse.setName(request.getParameter("name"));
            nurse.setPhone(request.getParameter("phone"));
            nurse.setEmail(request.getParameter("email"));
            if (request.getParameter("id") != null) {
                nurse.setId(Integer.parseInt(request.getParameter("id")));
            }
            request.setAttribute("nurse", nurse);
            request.getRequestDispatcher("nurseForm.jsp").forward(request, response);
        } else {
            try {
                listNurses(request, response);
            } catch (SQLException e) {
                throw new ServletException(e);
            }
        }
    }
    
    private void listNurses(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        List<Nurse> nurses = nurseDAO.getAllNurses();
        request.setAttribute("nurses", nurses);
        request.getRequestDispatcher("nurseList.jsp").forward(request, response);
    }
    
    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("nurse", new Nurse());
        request.getRequestDispatcher("nurseForm.jsp").forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Nurse nurse = nurseDAO.getNurseById(id);
        request.setAttribute("nurse", nurse);
        request.getRequestDispatcher("nurseForm.jsp").forward(request, response);
    }
    
    private void insertNurse(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        Nurse nurse = new Nurse();
        nurse.setName(request.getParameter("name"));
        nurse.setPhone(request.getParameter("phone"));
        nurse.setEmail(request.getParameter("email"));
        
        try {
            boolean success = nurseDAO.addNurse(nurse);
            if (success) {
            	response.sendRedirect(request.getContextPath() + "/nurse?action=list");
            } else {
                request.setAttribute("error", "Failed to add nurse");
                request.setAttribute("nurse", nurse);
                request.getRequestDispatcher("nurseForm.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            throw e;
        }
    }
    
    private void updateNurse(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Nurse nurse = new Nurse(
            id,
            request.getParameter("name"),
            request.getParameter("phone"),
            request.getParameter("email")
        );
        
        try {
            boolean success = nurseDAO.updateNurse(nurse);
            if (success) {
            	response.sendRedirect(request.getContextPath() + "/nurse?action=list");
            } else {
                request.setAttribute("error", "Failed to update nurse");
                request.setAttribute("nurse", nurse);
                request.getRequestDispatcher("nurseForm.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            throw e;
        }
    }
    
    private void deleteNurse(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        nurseDAO.deleteNurse(id);
        response.sendRedirect(request.getContextPath() + "/nurse?action=list");
    }
}