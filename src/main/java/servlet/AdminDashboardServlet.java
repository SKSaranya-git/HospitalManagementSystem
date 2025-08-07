package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/adminDashboard")
public class AdminDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Retrieve admin details from the database if needed
        // For example, fetching doctors or users (this is just a placeholder)
        request.setAttribute("message", "Welcome to the Admin Dashboard!");

        // Forward the request to the JSP page
       // request.getRequestDispatcher("/adminDashboard.jsp").forward(request, response);
    }
}
