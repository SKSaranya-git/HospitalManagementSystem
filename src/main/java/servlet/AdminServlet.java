package servlet;

import dao.AdminDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Admin;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/admin/*")
public class AdminServlet extends HttpServlet {
    private AdminDAO adminDAO;
    
    @Override
    public void init() throws ServletException {
        try {
            try {
				adminDAO = new AdminDAO();
				
			} catch (Throwable e) {
				
				e.printStackTrace();
				
			}
        } catch (Exception e) {
            throw new ServletException("Failed to initialize AdminDAO", e);
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getPathInfo();
        
        try {
            if (action == null) action = "/list";
            
            switch (action) {
                case "/new":
                    showNewForm(request, response);
                    break;
                case "/insert":
                    insertAdmin(request, response);
                    break;
                case "/delete":
                    deleteAdmin(request, response);
                    break;
                case "/edit":
                    showEditForm(request, response);
                    break;
                case "/update":
                    updateAdmin(request, response);
                    break;
                case "/list":
                default:
                    listAdmins(request, response);
                    break;
            }
        } catch (SQLException ex) {
            request.setAttribute("error", "Database error occurred");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        } catch (NumberFormatException ex) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid ID format");
        }
    }
    
    private void listAdmins(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
    	 
        request.setAttribute("admins", adminDAO.getAllAdmins());
        request.getRequestDispatcher("/adminList.jsp").forward(request, response);
    }
    
    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/adminForm.jsp").forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Admin admin = adminDAO.getAdminById(id);
        if (admin == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Admin not found");
            return;
        }
        request.setAttribute("admin", admin);
        request.getRequestDispatcher("/adminForm.jsp").forward(request, response);
    }
    
    private void insertAdmin(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        
        if (name == null || name.trim().isEmpty() || 
            email == null || email.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Name and email are required");
            return;
        }
        
        Admin admin = new Admin();
        admin.setName(name.trim());
        admin.setEmail(email.trim());
        admin.setPhone(phone != null ? phone.trim() : null);
        
        adminDAO.addAdmin(admin);
        response.sendRedirect(request.getContextPath() + "/admin/list");
    }
    
    private void updateAdmin(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        
        if (name == null || name.trim().isEmpty() || 
            email == null || email.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Name and email are required");
            return;
        }
        
        Admin admin = new Admin(id, name.trim(), email.trim(),phone != null ? phone.trim() : null);
        adminDAO.updateAdmin(admin);
        response.sendRedirect(request.getContextPath() + "/admin/list");
    }
    
    private void deleteAdmin(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        adminDAO.deleteAdmin(id);
        response.sendRedirect(request.getContextPath() + "/admin/list");
    }
}