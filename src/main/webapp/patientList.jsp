<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Patient List</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    <style>
        :root {
            --primary-color: #4e73df;
            --secondary-color: #f8f9fc;
            --accent-color: #1cc88a;
            --dark-color: #5a5c69;
            --light-color: #f8f9fc;
        }
        
        body {
            background-color: var(--secondary-color);
            font-family: 'Nunito', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
        }
        
        .container {
            background-color: white;
            border-radius: 15px;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.15);
            padding: 2rem;
            margin-top: 2rem;
            margin-bottom: 2rem;
        }
        
        h1 {
            color: var(--dark-color);
            font-weight: 600;
            margin-bottom: 1.5rem;
            position: relative;
            padding-bottom: 0.5rem;
        }
        
        h1:after {
            content: '';
            position: absolute;
            left: 50%;
            transform: translateX(-50%);
            bottom: 0;
            width: 80px;
            height: 3px;
            background: var(--accent-color);
        }
        
        .action-column {
            width: 150px;
        }
        
        .table-responsive {
            margin-top: 20px;
            border-radius: 10px;
            overflow: hidden;
        }
        
        .action-buttons .btn {
            margin: 0 2px;
            min-width: 30px;
        }
        
        /* Header buttons container */
        .header-actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }
        
        /* Search bar container */
        .search-container {
            display: flex;
            flex-grow: 1;
            max-width: 500px;
            margin: 0 15px;
        }
        
        /* Add patient button */
        .add-patient-btn {
            transition: all 0.3s ease;
            white-space: nowrap;
        }
        
        .add-patient-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        
        /* Table styling */
        .table {
            border-collapse: separate;
            border-spacing: 0;
        }
        
        .table thead th {
            background: linear-gradient(135deg, var(--primary-color) 0%, #224abe 100%);
            color: white;
            border: none;
            font-weight: 600;
        }
        
        .table tbody tr {
            transition: all 0.2s ease;
        }
        
        .table tbody tr:hover {
            background-color: rgba(78, 115, 223, 0.05);
            transform: translateX(2px);
        }
        
        .table td, .table th {
            vertical-align: middle;
            padding: 1rem;
        }
        
        /* Responsive adjustments */
        @media (max-width: 992px) {
            .header-actions {
                flex-direction: column;
                align-items: stretch;
            }
            
            .search-container {
                max-width: 100%;
                margin: 10px 0;
            }
            
            .add-patient-btn {
                margin-top: 10px;
                align-self: flex-start;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1 class="text-center my-4">Patient Management</h1>
        
        <div class="header-actions">
            <a href="${pageContext.request.contextPath}/doctorDashboard.jsp" class="btn btn-secondary">
                <i class="fas fa-arrow-left"></i> Back to Dashboard
            </a>
            
            <div class="search-container">
                <form class="form-inline w-100" action="${pageContext.request.contextPath}/patients" method="get">
                    <input type="hidden" name="action" value="search">
                    <div class="input-group w-100">
                        <input type="text" class="form-control" placeholder="Search patients..." 
                               name="searchTerm" value="${param.searchTerm}" required>
                        <div class="input-group-append">
                            <button class="btn btn-outline-primary" type="submit">
                                <i class="fas fa-search"></i>
                            </button>
                            <c:if test="${not empty param.searchTerm}">
                                <a href="${pageContext.request.contextPath}/patients" class="btn btn-outline-danger">
                                    <i class="fas fa-times"></i>
                                </a>
                            </c:if>
                        </div>
                    </div>
                </form>
            </div>
            
            <a href="${pageContext.request.contextPath}/patients?action=new" class="btn btn-success add-patient-btn">
                <i class="fas fa-plus"></i> Add New Patient
            </a>
        </div>
        
        <c:if test="${empty patients}">
            <div class="alert alert-warning">
                No patients found
                <c:if test="${not empty param.searchTerm}">
                    for search term: <strong>${param.searchTerm}</strong>
                </c:if>
            </div>
        </c:if>
        
        <c:if test="${not empty patients}">
            <div class="table-responsive">
                <table class="table table-striped table-bordered table-hover">
                    <thead class="thead-dark">
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Date of Birth</th>
                            <th>Gender</th>
                            <th>Phone</th>
                            <th>Email</th>
                            <th class="action-column">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="patient" items="${patients}">
                            <tr>
                                <td><c:out value="${patient.patientId}" /></td>
                                <td><c:out value="${patient.firstName} ${patient.lastName}" /></td>
                                <td><c:out value="${patient.dateOfBirth}" /></td>
                                <td><c:out value="${patient.gender}" /></td>
                                <td><c:out value="${patient.phone}" /></td>
                                <td><c:out value="${patient.email}" /></td>
                                <td class="text-center action-buttons">
                                    <a href="${pageContext.request.contextPath}/patients?action=edit&id=${patient.patientId}" 
                                       class="btn btn-sm btn-primary" title="Edit">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/patients?action=delete&id=${patient.patientId}" 
                                       class="btn btn-sm btn-danger" title="Delete"
                                       onclick="return confirm('Are you sure you want to delete this patient?')">
                                        <i class="fas fa-trash-alt"></i>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/patients?action=view&id=${patient.patientId}" 
                                       class="btn btn-sm btn-info" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:if>
        
        <c:if test="${not empty message}">
            <div class="alert alert-${messageType} alert-dismissible fade show mt-3" role="alert">
                <c:out value="${message}" />
                <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
        </c:if>
    </div>

    <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>
    <script>
        $(document).ready(function() {
            setTimeout(function() {
                $(".alert").alert('close');
            }, 5000);
        });
    </script>
</body>
</html>