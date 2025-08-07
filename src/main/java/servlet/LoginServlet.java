package servlet;

import java.io.IOException;
import java.sql.SQLException;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO;
    
    @Override
    public void init() throws ServletException {
        try {
        	
        	
            userDAO = new UserDAO();
        } catch (SQLException e) {
            throw new ServletException("Failed to initialize UserDAO", e);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        if (username == null || password == null || username.isEmpty() || password.isEmpty()) {
            response.sendRedirect("login.jsp?error=empty_fields");
            return;
        }
        
        try {
        	// Authenticate user with provided credentials
            User user = userDAO.authenticateUser(username, password);
            
            if (user != null) {
                HttpSession session = request.getSession();
                session.setAttribute("user", user);
                
                switch (user.getRoleId()) {
                    case 1: // Admin
                        response.sendRedirect("adminDashboard.jsp");
                        break;
                    case 2: // Doctor
                        response.sendRedirect("doctorDashboard.jsp");
                        break;
                    case 3: // Nurse
                        response.sendRedirect("nurseDashboard.jsp");
                        break;
                    case 4: // Patient
                        response.sendRedirect("patientDashboard.jsp");
                        break;
                    default:
                        response.sendRedirect("login.jsp?error=invalid_role");
                }
            } else {
            	 // Authentication failed (invalid credentials)
                response.sendRedirect("login.jsp?error=invalid_credentials");
            }
        } catch (Exception e) {
        	// Handle any unexpected exceptions
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=server_error");
        }
    }
}