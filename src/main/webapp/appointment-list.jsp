<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Appointment Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .status-badge {
            padding: 0.35em 0.65em;
            font-size: 0.75em;
            font-weight: 700;
            border-radius: 0.25rem;
        }
        .status-scheduled { background-color: #3498db; color: white; }
        .status-completed { background-color: #2ecc71; color: white; }
        .status-cancelled { background-color: #e74c3c; color: white; }
        .table-responsive { overflow-x: auto; }
        .action-btn { margin-right: 5px; }
    </style>
</head>
<body>
    <div class="container mt-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2>Appointment Management</h2>
            <a href="AppointmentServlet?action=new" class="btn btn-primary">
                <i class="fas fa-plus me-2"></i>New Appointment
            </a>
        </div>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger">${errorMessage}</div>
        </c:if>

        <div class="table-responsive">
            <table class="table table-striped table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Patient</th>
                        <th>Doctor</th>
                        <th>Date & Time</th>
                        <th>Reason</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="appointment" items="${appointments}">
                        <tr>
                            <td>${appointment.id}</td>
                            <td>${appointment.patientName}</td>
                            <td>${appointment.doctorName} (${appointment.doctorSpecialization})</td>
                            <td>${appointment.appointmentDate}</td>
                            <td>${appointment.reason}</td>
                            <td>
                                <span class="status-badge status-${appointment.status.name().toLowerCase()}">
                                    ${appointment.status}
                                </span>
                            </td>
                            <td>
                                <a href="AppointmentServlet?action=view&id=${appointment.id}" class="btn btn-sm btn-info action-btn">
                                    <i class="fas fa-eye"></i>
                                </a>
                                <a href="AppointmentServlet?action=edit&id=${appointment.id}" class="btn btn-sm btn-warning action-btn">
                                    <i class="fas fa-edit"></i>
                                </a>
                                <a href="AppointmentServlet?action=delete&id=${appointment.id}" class="btn btn-sm btn-danger action-btn" 
                                   onclick="return confirm('Are you sure you want to delete this appointment?')">
                                    <i class="fas fa-trash"></i>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>