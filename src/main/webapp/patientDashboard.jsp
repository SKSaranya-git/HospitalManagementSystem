<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Patient Dashboard</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Custom CSS -->
    <style>
        :root {
            --patient-primary: #3498db;
            --patient-secondary: #2980b9;
            --patient-accent: #e74c3c;
            --patient-light: #ecf0f1;
            --patient-dark: #2c3e50;
            --patient-success: #2ecc71;
        }
        
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .patient-header {
            background: linear-gradient(135deg, var(--patient-primary), var(--patient-secondary));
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
            border-top: 4px solid var(--patient-primary);
        }
        
        .dashboard-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 15px rgba(0,0,0,0.1);
        }
        
        .card-icon {
            font-size: 2.5rem;
            color: var(--patient-primary);
            margin-bottom: 1rem;
        }
        
        .btn-patient {
            background-color: var(--patient-primary);
            border-color: var(--patient-primary);
            padding: 0.75rem 1.5rem;
            font-weight: 500;
            letter-spacing: 0.5px;
        }
        
        .btn-patient:hover {
            background-color: var(--patient-secondary);
            border-color: var(--patient-secondary);
        }
        
        .btn-logout {
            background-color: var(--patient-accent);
            border-color: var(--patient-accent);
        }
        
        .btn-logout:hover {
            background-color: #c0392b;
            border-color: #c0392b;
        }
        
        .welcome-text {
            font-weight: 300;
        }
        
        .patient-name {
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
        
        .health-card {
            border-left: 4px solid var(--patient-success);
        }
        
        .quick-actions {
            background-color: white;
            border-radius: 10px;
            padding: 1.5rem;
            margin-bottom: 2rem;
        }
        
        .profile-summary {
            background-color: #f8f9fa;
            border-radius: 10px;
            padding: 1.5rem;
        }
    </style>
</head>
<body>
    <!-- Header Section -->
    <header class="patient-header">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h1 class="welcome-text">Welcome back,</h1>
                    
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
                <div class="col-md-6 col-lg-4">
                    <a href="PatientServlet?action=viewProfile" class="btn btn-patient w-100">
                        <i class="fas fa-user-circle me-2"></i>My Profile
                    </a>
                </div>
                <div class="col-md-6 col-lg-4">
                    <a href="PatientServlet?action=viewAppointments" class="btn btn-patient w-100">
                        <i class="fas fa-calendar-alt me-2"></i>My Appointments
                    </a>
                </div>
                <div class="col-md-6 col-lg-4">
                    <button class="btn btn-patient w-100">
                        <i class="fas fa-plus-circle me-2"></i>Book Appointment
                    </button>
                </div>
                <div class="col-md-6 col-lg-4">
                    <button class="btn btn-patient w-100">
                        <i class="fas fa-file-medical me-2"></i>Medical Records
                    </button>
                </div>
                <div class="col-md-6 col-lg-4">
                    <button class="btn btn-patient w-100">
                        <i class="fas fa-prescription me-2"></i>My Prescriptions
                    </button>
                </div>
                <div class="col-md-6 col-lg-4">
                    <button class="btn btn-patient w-100">
                        <i class="fas fa-comment-medical me-2"></i>Message Doctor
                    </button>
                </div>
            </div>
        </div>

        <!-- Dashboard Cards -->
        <div class="row">
            <!-- Profile Summary -->
            <div class="col-lg-5 mb-4">
                <div class="card dashboard-card h-100">
                    <div class="card-body">
                        <h5 class="card-title">
                            <i class="fas fa-user-circle me-2"></i>My Profile Summary
                        </h5>
                        <div class="profile-summary mt-3">
                            <div class="row mb-3">
                                <div class="col-6">
                                    <p class="mb-1 text-muted">Age</p>
                                    <h6>35</h6>
                                </div>
                                <div class="col-6">
                                    <p class="mb-1 text-muted">Gender</p>
                                    <h6>Male</h6>
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-6">
                                    <p class="mb-1 text-muted">Blood Type</p>
                                    <h6>O+</h6>
                                </div>
                                <div class="col-6">
                                    <p class="mb-1 text-muted">Primary Doctor</p>
                                    <h6>Dr. Smith</h6>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-12">
                                    <p class="mb-1 text-muted">Last Visit</p>
                                    <h6>June 15, 2023</h6>
                                </div>
                            </div>
                        </div>
                        <a href="PatientServlet?action=viewProfile" class="btn btn-outline-primary mt-3 w-100">
                            <i class="fas fa-edit me-2"></i>Edit Profile
                        </a>
                    </div>
                </div>
            </div>

            <!-- Upcoming Appointments -->
            <div class="col-lg-7 mb-4">
                <div class="card dashboard-card h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h5 class="card-title mb-0">
                                <i class="fas fa-calendar-day me-2"></i>Upcoming Appointments
                            </h5>
                            <span class="badge bg-primary rounded-pill">2</span>
                        </div>
                        <div class="list-group">
                            <a href="#" class="list-group-item list-group-item-action">
                                <div class="d-flex w-100 justify-content-between">
                                    <h6 class="mb-1">Annual Checkup</h6>
                                    <small class="text-muted">Tomorrow, 10:00 AM</small>
                                </div>
                                <div class="d-flex justify-content-between align-items-center">
                                    <p class="mb-1">With Dr. Johnson</p>
                                    <span class="badge appointment-badge status-scheduled">Confirmed</span>
                                </div>
                            </a>
                            <a href="#" class="list-group-item list-group-item-action">
                                <div class="d-flex w-100 justify-content-between">
                                    <h6 class="mb-1">Follow-up Consultation</h6>
                                    <small class="text-muted">June 30, 2:15 PM</small>
                                </div>
                                <div class="d-flex justify-content-between align-items-center">
                                    <p class="mb-1">With Dr. Smith</p>
                                    <span class="badge appointment-badge status-scheduled">Confirmed</span>
                                </div>
                            </a>
                        </div>
                        <a href="PatientServlet?action=viewAppointments" class="btn btn-outline-primary mt-3 w-100">
                            <i class="fas fa-list me-2"></i>View All Appointments
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Health Summary -->
        <div class="row">
            <div class="col-12 mb-4">
                <div class="card dashboard-card health-card">
                    <div class="card-body">
                        <h5 class="card-title">
                            <i class="fas fa-heartbeat me-2"></i>Health Summary
                        </h5>
                        <div class="row mt-3 text-center">
                            <div class="col-md-3 mb-3 mb-md-0">
                                <h3>120/80</h3>
                                <p class="text-muted">Blood Pressure</p>
                            </div>
                            <div class="col-md-3 mb-3 mb-md-0">
                                <h3>98.6°F</h3>
                                <p class="text-muted">Temperature</p>
                            </div>
                            <div class="col-md-3 mb-3 mb-md-0">
                                <h3>72</h3>
                                <p class="text-muted">Pulse</p>
                            </div>
                            <div class="col-md-3">
                                <h3>22</h3>
                                <p class="text-muted">BMI</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Quick Links -->
        <div class="row">
            <div class="col-md-4 mb-4">
                <div class="card dashboard-card">
                    <div class="card-body text-center">
                        <div class="card-icon">
                            <i class="fas fa-pills"></i>
                        </div>
                        <h5>Medications</h5>
                        <p class="text-muted">View your current prescriptions</p>
                        <button class="btn btn-outline-primary w-100">View Medications</button>
                    </div>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="card dashboard-card">
                    <div class="card-body text-center">
                        <div class="card-icon">
                            <i class="fas fa-file-medical-alt"></i>
                        </div>
                        <h5>Test Results</h5>
                        <p class="text-muted">Access your lab reports</p>
                        <button class="btn btn-outline-primary w-100">View Results</button>
                    </div>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="card dashboard-card">
                    <div class="card-body text-center">
                        <div class="card-icon">
                            <i class="fas fa-comments"></i>
                        </div>
                        <h5>Messages</h5>
                        <p class="text-muted">Communicate with your doctor</p>
                        <button class="btn btn-outline-primary w-100">View Messages</button>
                    </div>
                </div>
            </div>
        </div>
    </main>
    <script type="text/javascript" src="https://www.gstatic.com/charts/loader.js"></script>
    
     
    <!-- Footer -->
    <footer class="bg-dark text-white py-3 mt-5">
        <div class="container text-center">
            <p class="mb-0">Hospital Management System &copy; 2023 | Patient Portal</p>
        </div>
    </footer>

    <!-- Bootstrap 5 JS Bundle with Popper -->
   
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>