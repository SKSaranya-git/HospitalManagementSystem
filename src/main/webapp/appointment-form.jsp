<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${empty appointment ? 'Add New' : 'Edit'} Appointment</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .form-container {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
            background-color: #f8f9fa;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .form-header {
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #dee2e6;
        }
    </style>
</head>
<body>
    <div class="container mt-4">
        <div class="form-container">
            <div class="form-header">
                <h2>${empty appointment ? 'Add New' : 'Edit'} Appointment</h2>
            </div>

            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger">${errorMessage}</div>
            </c:if>

            <form action="AppointmentServlet" method="post">
                <input type="hidden" name="action" value="${empty appointment ? 'insert' : 'update'}">
                <c:if test="${not empty appointment}">
                    <input type="hidden" name="id" value="${appointment.id}">
                </c:if>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="patientId" class="form-label">Patient ID</label>
                        <input type="number" class="form-control" id="patientId" name="patientId" 
                               value="${appointment.patientId}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="doctorId" class="form-label">Doctor ID</label>
                        <input type="number" class="form-control" id="doctorId" name="doctorId" 
                               value="${appointment.doctorId}" required>
                    </div>
                </div>

                <div class="mb-3">
                    <label for="appointmentDate" class="form-label">Appointment Date & Time</label>
                    <input type="datetime-local" class="form-control" id="appointmentDate" name="appointmentDate" 
                           value="${appointment.appointmentDate}" required>
                </div>

                <div class="mb-3">
                    <label for="reason" class="form-label">Reason</label>
                    <textarea class="form-control" id="reason" name="reason" rows="3" required>${appointment.reason}</textarea>
                </div>

                <div class="mb-3">
                    <label for="status" class="form-label">Status</label>
                    <select class="form-select" id="status" name="status" required>
                        <option value="">Select Status</option>
                        <option value="SCHEDULED" ${appointment.status == 'SCHEDULED' ? 'selected' : ''}>Scheduled</option>
                        <option value="COMPLETED" ${appointment.status == 'COMPLETED' ? 'selected' : ''}>Completed</option>
                        <option value="CANCELLED" ${appointment.status == 'CANCELLED' ? 'selected' : ''}>Cancelled</option>
                    </select>
                </div>

                <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                    <a href="AppointmentServlet?action=list" class="btn btn-secondary me-md-2">
                        <i class="fas fa-times me-1"></i> Cancel
                    </a>
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-save me-1"></i> Save
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>