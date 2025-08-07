<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin Dashboard</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Custom CSS -->
    <style>
        :root {
            --primary-color: #2c3e50;
            --secondary-color: #3498db;
            --accent-color: #e74c3c;
            --light-bg: #f8f9fa;
            --dark-text: #2c3e50;
            --light-text: #ecf0f1;
        }
        
        body {
            background-color: var(--light-bg);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .dashboard-header {
            background: linear-gradient(135deg, var(--primary-color), #34495e);
            color: white;
            padding: 2rem 0;
            margin-bottom: 2rem;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        
        .admin-nav {
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
            padding: 1.5rem;
            margin-bottom: 2rem;
        }
        
        .nav-card {
            transition: all 0.3s ease;
            border: none;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
            margin-bottom: 1.5rem;
        }
        
        .nav-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 15px rgba(0,0,0,0.1);
        }
        
        .nav-card .card-body {
            padding: 1.5rem;
            text-align: center;
        }
        
        .nav-icon {
            font-size: 2.5rem;
            margin-bottom: 1rem;
            color: var(--secondary-color);
        }
        
        .nav-card .btn {
            width: 100%;
            padding: 0.5rem;
            font-weight: 500;
            letter-spacing: 0.5px;
        }
        
        .logout-btn {
            background-color: var(--accent-color);
            border-color: var(--accent-color);
        }
        
        .logout-btn:hover {
            background-color: #c0392b;
            border-color: #c0392b;
        }
        
        .welcome-text {
            font-weight: 300;
            margin-bottom: 0.5rem;
        }
        
        .username-text {
            font-weight: 600;
        }
        
        footer {
            background-color: var(--primary-color);
            color: white;
            padding: 1.5rem 0;
            margin-top: 2rem;
        }
    </style>
</head>
<body>
    <!-- Header Section -->
    <header class="dashboard-header">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h1 class="welcome-text">Welcome,</h1>
                    <h2 class="username-text mb-0">
                        <c:out value="${user.username}" default="Admin" />
                    </h2>
                </div>
                <div class="col-md-4 text-md-end">
                    <a href="logout.jsp" class="btn btn-danger logout-btn">
                        <i class="fas fa-sign-out-alt me-2"></i>Logout
                    </a>
                </div>
            </div>
        </div>
    </header>

    <!-- Main Content -->
    <main class="container">
        <div class="row">
            <!-- Navigation Cards -->
            <div class="col-lg-4 col-md-6">
                <div class="card nav-card">
                    <div class="card-body">
                        <div class="nav-icon">
                            <i class="fas fa-user-shield"></i>
                        </div>
                        <h5 class="card-title">Admin Management</h5>
                        <p class="card-text">Manage all system administrators</p>
                         <a href="${pageContext.request.contextPath}/admin/list" class="btn btn-primary">
                               <i class="fas fa-users-cog me-2"></i>Manage Admins
                         </a>

                    </div>
                </div>
            </div>
            
            <div class="col-lg-4 col-md-6">
                <div class="card nav-card">
                    <div class="card-body">
                        <div class="nav-icon">
                            <i class="fas fa-user-md"></i>
                        </div>
                        <h5 class="card-title">Doctor Management</h5>
                        <p class="card-text">Manage all doctors in the system</p>
                       
                      <a href="${pageContext.request.contextPath}/doctor?action=list" class="btn btn-primary">
                      
                                <i class="fas fa-stethoscope me-2"></i>Manage Doctors
                                    </a>
                                     
                    </div>
                </div>
            </div>
            
            <div class="col-lg-4 col-md-6">
                <div class="card nav-card">
                    <div class="card-body">
                        <div class="nav-icon">
                            <i class="fas fa-user-nurse"></i>
                        </div>
                     <h5 class="card-title">Nurse Management</h5>
<p class="card-text">Manage all nursing staff</p>
<a href="${pageContext.request.contextPath}/nurse?action=list" class="btn btn-primary">
    <i class="fas fa-syringe me-2"></i>Manage Nurses
</a>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Quick Stats Section (Optional) -->
        <div class="row mt-4">
            <div class="col-12">
                <div class="card">
                    <div class="card-header bg-primary text-white">
                        <h5 class="mb-0"><i class="fas fa-chart-line me-2"></i>System Overview</h5>
                    </div>
                    <div class="card-body">
                        <div class="row text-center">
                            <div class="col-md-4 mb-3 mb-md-0">
                                <h3>25</h3>
                                <p class="text-muted">Active Doctors</p>
                            </div>
                            <div class="col-md-4 mb-3 mb-md-0">
                                <h3>48</h3>
                                <p class="text-muted">Registered Nurses</p>
                            </div>
                            <div class="col-md-4">
                                <h3>312</h3>
                                <p class="text-muted">Total Patients</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <!-- Footer -->
    <footer class="text-center">
        <div class="container">
            <p class="mb-0">Hospital Management System &copy; 2023 | Admin Dashboard</p>
        </div>
    </footer>

    <!-- Bootstrap 5 JS Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>