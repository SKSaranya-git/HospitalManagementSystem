package servlet;

import dao.AppointmentDAO;
import model.Appointment;
import model.Appointment.Status;
import util.DBConnection;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

@WebServlet("/AppointmentServlet")
public class AppointmentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private AppointmentDAO appointmentDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        Connection connection = null;
		try {
			connection = DBConnection.getConnection();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

        appointmentDAO = new AppointmentDAO(connection);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        try {
            switch (action) {
                case "list":
                    listAppointments(request, response);
                    break;
                case "new":
                    showNewForm(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "delete":
                    deleteAppointment(request, response);
                    break;
                case "view":
                    viewAppointment(request, response);
                    break;
                default:
                    listAppointments(request, response);
                    break;
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        try {
            switch (action) {
                case "insert":
                    insertAppointment(request, response);
                    break;
                case "update":
                    updateAppointment(request, response);
                    break;
                default:
                    listAppointments(request, response);
                    break;
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    private void listAppointments(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            List<Appointment> appointments = appointmentDAO.getAllAppointments();
            request.setAttribute("appointments", appointments);
            RequestDispatcher dispatcher = request.getRequestDispatcher("appointment-list.jsp");
            dispatcher.forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Failed to retrieve appointments", e);
        }
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("appointment-form.jsp");
        dispatcher.forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Appointment appointment = appointmentDAO.getAppointmentById(id);
            if (appointment == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }
            request.setAttribute("appointment", appointment);
            RequestDispatcher dispatcher = request.getRequestDispatcher("appointment-form.jsp");
            dispatcher.forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Failed to retrieve appointment for editing", e);
        }
    }

    private void insertAppointment(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int patientId = Integer.parseInt(request.getParameter("patientId"));
            int doctorId = Integer.parseInt(request.getParameter("doctorId"));
            LocalDateTime appointmentDate = LocalDateTime.parse(request.getParameter("appointmentDate"));
            String reason = request.getParameter("reason");
            Status status = Status.valueOf(request.getParameter("status"));
            
            Appointment newAppointment = new Appointment(patientId, doctorId, appointmentDate, reason, status);
            boolean success = appointmentDAO.addAppointment(newAppointment);
            
            if (success) {
                response.sendRedirect("AppointmentServlet?action=list");
            } else {
                request.setAttribute("errorMessage", "Failed to add appointment");
                RequestDispatcher dispatcher = request.getRequestDispatcher("appointment-form.jsp");
                dispatcher.forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error adding appointment: " + e.getMessage());
            RequestDispatcher dispatcher = request.getRequestDispatcher("appointment-form.jsp");
            dispatcher.forward(request, response);
        }
    }

    private void updateAppointment(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            int patientId = Integer.parseInt(request.getParameter("patientId"));
            int doctorId = Integer.parseInt(request.getParameter("doctorId"));
            LocalDateTime appointmentDate = LocalDateTime.parse(request.getParameter("appointmentDate"));
            String reason = request.getParameter("reason");
            Status status = Status.valueOf(request.getParameter("status"));
            
            Appointment appointment = new Appointment(patientId, doctorId, appointmentDate, reason, status);
            appointment.setId(id);
            
            boolean success = appointmentDAO.updateAppointment(appointment);
            
            if (success) {
                response.sendRedirect("AppointmentServlet?action=list");
            } else {
                request.setAttribute("errorMessage", "Failed to update appointment");
                RequestDispatcher dispatcher = request.getRequestDispatcher("appointment-form.jsp");
                dispatcher.forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error updating appointment: " + e.getMessage());
            RequestDispatcher dispatcher = request.getRequestDispatcher("appointment-form.jsp");
            dispatcher.forward(request, response);
        }
    }

    private void deleteAppointment(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            boolean success = appointmentDAO.deleteAppointment(id);
            
            if (success) {
                response.sendRedirect("AppointmentServlet?action=list");
            } else {
                request.setAttribute("errorMessage", "Failed to delete appointment");
                RequestDispatcher dispatcher = request.getRequestDispatcher("appointment-list.jsp");
                dispatcher.forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Failed to delete appointment", e);
        }
    }

    private void viewAppointment(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Appointment appointment = appointmentDAO.getAppointmentById(id);
            if (appointment == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }
            request.setAttribute("appointment", appointment);
            RequestDispatcher dispatcher = request.getRequestDispatcher("appointment-view.jsp");
            dispatcher.forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Failed to retrieve appointment", e);
        }
    }
}