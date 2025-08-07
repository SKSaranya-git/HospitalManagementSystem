<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Appointment Details</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .detail-card {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
            background-color: #f8f9fa;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .detail-header {
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #dee2e6;
        }
        .detail-label {
            font-weight: 600;
            color: #495057;
        }
        .status-badge {
            padding: 0.35em 0.65em;
            font-size: 0.9em;
            font-weight: 700;
            border-radius: 0.25rem;
        }
        .status-scheduled { background-color: #3498db; color: white; }
        .status-completed { background-color: #2ecc71; color: white; }
        .status-cancelled { background-color: #e74c3c; color: white; }
    </style>
</head>
<body>
    <div class="container mt-4">
        <div class="detail-card">
            <div class="detail-header d-flex justify-content-between align-items-center">
                <h2>Appointment Details</h2>
                <a href="AppointmentServlet?action=list" class="btn btn-outline-secondary">
                    <i class="fas fa-arrow-left me-1"></i> Back to List
                </a>
            </div>

            <div class="row mb-3">
                <div class="col-md-6">
                    <p class="detail-label">Appointment ID</p>
                    <p>${appointment.id}</p>
                </div>
                <div class="col-md-6">
                    <p class="detail-label">Status</p>
                    <p>
                        <span class="status-badge status-${appointment.status.name().toLowerCase()}">
                            ${appointment.status}
                        </span>
                    </p>
                </div>
            </div>

            <div class="row mb-3">
                <div class="col-md-6">
                    <p class="detail-label">Patient</p>
                    <p>${appointment.patientName} (ID: ${appointment.patientId})</p>
                </div>
                <div class="col-md-6">
                    <p class="detail-label">Doctor</p>
                    <p>${appointment.doctorName} (${appointment.doctorSpecialization})</p>
                </div>
            </div>

            <div class="row mb-3">
                <div class="col-md-6">
                    <p class="detail-label">Date & Time</p>
                    <p>${appointment.appointmentDate}</p>
                </div>
                <div class="col-md-6">
                    <p class="detail-label">Reason</p>
                    <p>${appointment.reason}</p>
                </div>
            </div>

            <div class="d-grid gap-2 d-md-flex justify-content-md-end mt-4">
                <a href="AppointmentServlet?action=edit&id=${appointment.id}" class="btn btn-warning me-md-2">
                    <i class="fas fa-edit me-1"></i> Edit
                </a>
                <a href="AppointmentServlet?action=delete&id=${appointment.id}" class="btn btn-danger" 
                   onclick="return confirm('Are you sure you want to delete this appointment?')">
                    <i class="fas fa-trash me-1"></i> Delete
                </a>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>