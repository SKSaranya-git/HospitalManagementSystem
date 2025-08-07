<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Nurse Dashboard</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Custom CSS -->
    <style>
        :root {
            --nurse-primary: #3498db;
            --nurse-secondary: #2980b9;
            --nurse-accent: #e74c3c;
            --nurse-light: #ecf0f1;
            --nurse-dark: #2c3e50;
            --nurse-success: #2ecc71;
        }
        
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .nurse-header {
            background: linear-gradient(135deg, var(--nurse-primary), var(--nurse-secondary));
            color: white;
            padding: 2rem 0;
            margin-bottom: 2rem;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        
        .dashboard-card {
            transition: all 0.3s ease;
            border: none;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
            margin-bottom: 1.5rem;
            border-top: 4px solid var(--nurse-primary);
        }
        
        .dashboard-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 15px rgba(0,0,0,0.1);
        }
        
        .card-icon {
            font-size: 2.5rem;
            color: var(--nurse-primary);
            margin-bottom: 1rem;
        }
        
        .btn-nurse {
            background-color: var(--nurse-primary);
            border-color: var(--nurse-primary);
            padding: 0.75rem 1.5rem;
            font-weight: 500;
            letter-spacing: 0.5px;
        }
        
        .btn-nurse:hover {
            background-color: var(--nurse-secondary);
            border-color: var(--nurse-secondary);
        }
        
        .btn-logout {
            background-color: var(--nurse-accent);
            border-color: var(--nurse-accent);
        }
        
        .btn-logout:hover {
            background-color: #c0392b;
            border-color: #c0392b;
        }
        
        .welcome-text {
            font-weight: 300;
        }
        
        .nurse-name {
            font-weight: 600;
        }
        
        .appointment-badge {
            font-size: 0.8rem;
            padding: 0.35rem 0.65rem;
        }
        
        .status-scheduled {
            background-color: #3498db;
        }
        
        .status-completed {
            background-color: #2ecc71;
        }
        
        .status-cancelled {
            background-color: #e74c3c;
        }
        
        .quick-actions {
            background-color: white;
            border-radius: 10px;
            padding: 1.5rem;
            margin-bottom: 2rem;
        }
        
        .patient-vitals {
            border-left: 4px solid var(--nurse-success);
        }
    </style>
</head>
<body>
  <!-- Header Section -->
<header class="nurse-header">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-8">
                <h1 class="welcome-text">Welcome,</h1>
                <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


            </div>
            <div class="col-md-4 text-md-end">
                <a href="logout.jsp" class="btn btn-logout btn-lg">
                    <i class="fas fa-sign-out-alt me-2"></i>Logout
                </a>
            </div>
        </div>
    </div>
</header>

    <!-- Main Content -->
    <main class="container">
        <!-- Quick Actions -->
        <div class="quick-actions mb-4">
            <div class="row g-4">
              <div class="col-md-6 col-lg-3">
    <a href="AppointmentServlet?action=list" class="btn btn-nurse w-100">
        <i class="fas fa-calendar-alt me-2"></i>Appointments
    </a>
</div>
<div class="col-md-6 col-lg-3">
    <a href="AppointmentServlet?action=new" class="btn btn-nurse w-100">
        <i class="fas fa-plus-circle me-2"></i>New Appointment
    </a>
</div>

                <div class="col-md-6 col-lg-3">
                    <button class="btn btn-nurse w-100">
                        <i class="fas fa-temperature-high me-2"></i>Record Vitals
                    </button>
                </div>
                <div class="col-md-6 col-lg-3">
                    <button class="btn btn-nurse w-100">
                        <i class="fas fa-procedures me-2"></i>Patient Check-in
                    </button>
                </div>
            </div>
        </div>

        <!-- Dashboard Cards -->
        <div class="row">
            <!-- Today's Appointments -->
            <div class="col-lg-6 mb-4">
                <div class="card dashboard-card h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h5 class="card-title mb-0">
                                <i class="fas fa-calendar-day me-2"></i>Today's Appointments
                            </h5>
                            <span class="badge bg-primary rounded-pill">8</span>
                        </div>
                        <div class="list-group">
                            <a href="#" class="list-group-item list-group-item-action">
                                <div class="d-flex w-100 justify-content-between">
                                    <h6 class="mb-1">John Smith</h6>
                                    <small class="text-muted">10:00 AM</small>
                                </div>
                                <div class="d-flex justify-content-between align-items-center">
                                    <p class="mb-1">Annual Physical</p>
                                    <span class="badge appointment-badge status-scheduled">Scheduled</span>
                                </div>
                            </a>
                            <a href="#" class="list-group-item list-group-item-action">
                                <div class="d-flex w-100 justify-content-between">
                                    <h6 class="mb-1">Sarah Johnson</h6>
                                    <small class="text-muted">11:30 AM</small>
                                </div>
                                <div class="d-flex justify-content-between align-items-center">
                                    <p class="mb-1">Vaccination</p>
                                    <span class="badge appointment-badge status-scheduled">Scheduled</span>
                                </div>
                            </a>
                            <a href="#" class="list-group-item list-group-item-action">
                                <div class="d-flex w-100 justify-content-between">
                                    <h6 class="mb-1">Michael Brown</h6>
                                    <small class="text-muted">2:15 PM</small>
                                </div>
                                <div class="d-flex justify-content-between align-items-center">
                                    <p class="mb-1">Blood Test</p>
                                    <span class="badge appointment-badge status-completed">Completed</span>
                                </div>
                            </a>
                        </div>
                        <a href="AppointmentServlet?action=list" class="btn btn-outline-primary mt-3 w-100">
    <i class="fas fa-list me-2"></i>View All Appointments
</a>

                    </div>
                </div>
            </div>

            <!-- Patient Vitals -->
            <div class="col-lg-6 mb-4">
                <div class="card dashboard-card patient-vitals h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h5 class="card-title mb-0">
                                <i class="fas fa-heartbeat me-2"></i>Recent Patient Vitals
                            </h5>
                            <button class="btn btn-sm btn-outline-success">
                                <i class="fas fa-plus me-1"></i>New
                            </button>
                        </div>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle">
                                <thead>
                                    <tr>
                                        <th>Patient</th>
                                        <th>BP</th>
                                        <th>Temp</th>
                                        <th>Pulse</th>
                                        <th>Time</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>Emma Wilson</td>
                                        <td>120/80</td>
                                        <td>98.6°F</td>
                                        <td>72</td>
                                        <td>09:15 AM</td>
                                    </tr>
                                    <tr>
                                        <td>David Lee</td>
                                        <td>118/78</td>
                                        <td>97.8°F</td>
                                        <td>68</td>
                                        <td>10:30 AM</td>
                                    </tr>
                                    <tr>
                                        <td>Olivia Martinez</td>
                                        <td>125/82</td>
                                        <td>99.1°F</td>
                                        <td>75</td>
                                        <td>11:45 AM</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Quick Stats -->
        <div class="row">
            <div class="col-md-4 mb-4">
                <div class="card dashboard-card">
                    <div class="card-body text-center">
                        <div class="card-icon">
                            <i class="fas fa-user-injured"></i>
                        </div>
                        <h3>15</h3>
                        <p class="text-muted">Patients Today</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="card dashboard-card">
                    <div class="card-body text-center">
                        <div class="card-icon">
                            <i class="fas fa-syringe"></i>
                        </div>
                        <h3>7</h3>
                        <p class="text-muted">Vaccinations</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="card dashboard-card">
                    <div class="card-body text-center">
                        <div class="card-icon">
                            <i class="fas fa-vial"></i>
                        </div>
                        <h3>5</h3>
                        <p class="text-muted">Tests Pending</p>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <!-- Footer -->
    <footer class="bg-dark text-white py-3 mt-5">
        <div class="container text-center">
            <p class="mb-0">Hospital Management System &copy; 2023 | Nurse Dashboard</p>
        </div>
    </footer>

    <!-- Bootstrap 5 JS Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>