<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Patient Management</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .form-container {
            background: white;
            border-radius: 8px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
            padding: 30px;
            margin: 40px auto;
            max-width: 900px; /* Increased from 700px to 900px */
            width: 90%; /* Added for better responsiveness */
        }
        
        .form-header {
            text-align: center;
            margin-bottom: 30px;
            color: #2c3e50;
            position: relative;
            padding-bottom: 15px;
        }
        
        .form-header:after {
            content: '';
            position: absolute;
            width: 60px;
            height: 3px;
            background: linear-gradient(to right, #3498db, #2ecc71);
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
        }
        
        .form-group label {
            font-weight: 500;
            color: #495057;
            margin-bottom: 8px;
        }
        
        .form-control {
            border-radius: 4px;
            border: 1px solid #ced4da;
            padding: 12px 15px;
            transition: all 0.3s;
            font-size: 15px;
            color: #495057;
            background-color: #fff;
        }
        
        .form-control:focus {
            border-color: #80bdff;
            box-shadow: 0 0 0 0.2rem rgba(0,123,255,0.25);
            color: #495057;
        }
        
        /* Improved placeholder visibility */
        .form-control::placeholder {
            color: #adb5bd;
            opacity: 1;
        }
        
        /* Better select dropdown styling */
        select.form-control {
            -webkit-appearance: none;
            -moz-appearance: none;
            appearance: none;
            background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 15px center;
            background-size: 15px;
        }
        
        /* Textarea specific styling */
        textarea.form-control {
            min-height: 100px;
            line-height: 1.5;
        }
        
        .btn-submit {
            background: linear-gradient(to right, #3498db, #2ecc71);
            border: none;
            padding: 12px 25px;
            font-weight: 500;
            transition: all 0.3s;
            font-size: 15px;
        }
        
        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        
        .btn-cancel {
            background: #6c757d;
            border: none;
            padding: 12px 25px;
            font-weight: 500;
            font-size: 15px;
        }
        
        .action-buttons {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-top: 30px;
        }
        
        /* Date input specific styling */
        input[type="date"].form-control {
            position: relative;
        }
        
        input[type="date"].form-control::-webkit-calendar-picker-indicator {
            position: absolute;
            right: 15px;
            width: 20px;
            height: 20px;
            padding: 0;
            opacity: 0.7;
        }
        
        @media (max-width: 992px) {
            .form-container {
                max-width: 800px;
            }
        }
        
        @media (max-width: 768px) {
            .form-container {
                padding: 20px;
                margin: 20px auto;
                max-width: 95%;
            }
            
            .form-control {
                padding: 10px 12px;
            }
            
            .action-buttons {
                flex-direction: column;
                gap: 10px;
            }
            
            .btn-submit, .btn-cancel {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="form-container">
            <h2 class="form-header">
                <c:if test="${patient == null}">Add New Patient</c:if>
                <c:if test="${patient != null}">Edit Patient</c:if>
            </h2>

            <form action="${pageContext.request.contextPath}/patients?action=${patient == null ? 'insert' : 'update'}" method="post">
                <c:if test="${not empty patient.patientId}">
                    <input type="hidden" name="id" value="${patient.patientId}">
                    <input type="hidden" name="action" value="update">
                </c:if>
                <c:if test="${empty patient.patientId}">
                    <input type="hidden" name="action" value="insert">
                </c:if>
            
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="firstName">First Name</label>
                            <input type="text" class="form-control" id="firstName" name="firstName" 
                                   value="<c:out value='${patient.firstName}' />" required
                                   placeholder="Enter first name">
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="lastName">Last Name</label>
                            <input type="text" class="form-control" id="lastName" name="lastName" 
                                   value="<c:out value='${patient.lastName}' />" required
                                   placeholder="Enter last name">
                        </div>
                    </div>
                </div>
                
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="dateOfBirth">Date of Birth</label>
                            <input type="date" class="form-control" id="dateOfBirth" name="dateOfBirth" 
                                   value="<c:out value='${patient.dateOfBirth}' />" required>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="gender">Gender</label>
                            <select class="form-control" id="gender" name="gender" required>
                                <option value="" disabled selected>Select Gender</option>
                                <option value="Male" <c:if test="${patient.gender == 'Male'}">selected</c:if>>Male</option>
                                <option value="Female" <c:if test="${patient.gender == 'Female'}">selected</c:if>>Female</option>
                                <option value="Other" <c:if test="${patient.gender == 'Other'}">selected</c:if>>Other</option>
                            </select>
                        </div>
                    </div>
                </div>
                
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="phone">Phone</label>
                            <input type="tel" class="form-control" id="phone" name="phone" 
                                   value="<c:out value='${patient.phone}' />" required
                                   placeholder="Enter phone number">
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="email">Email</label>
                            <input type="email" class="form-control" id="email" name="email" 
                                   value="<c:out value='${patient.email}' />"
                                   placeholder="Enter email address">
                        </div>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="address">Address</label>
                    <textarea class="form-control" id="address" name="address" rows="2"
                              placeholder="Enter full address"><c:out value='${patient.address}' /></textarea>
                </div>
                
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="bloodType">Blood Type</label>
                            <select class="form-control" id="bloodType" name="bloodType">
                                <option value="" disabled selected>Select Blood Type</option>
                                <option value="A+" <c:if test="${patient.bloodType == 'A+'}">selected</c:if>>A+</option>
                                <option value="A-" <c:if test="${patient.bloodType == 'A-'}">selected</c:if>>A-</option>
                                <option value="B+" <c:if test="${patient.bloodType == 'B+'}">selected</c:if>>B+</option>
                                <option value="B-" <c:if test="${patient.bloodType == 'B-'}">selected</c:if>>B-</option>
                                <option value="AB+" <c:if test="${patient.bloodType == 'AB+'}">selected</c:if>>AB+</option>
                                <option value="AB-" <c:if test="${patient.bloodType == 'AB-'}">selected</c:if>>AB-</option>
                                <option value="O+" <c:if test="${patient.bloodType == 'O+'}">selected</c:if>>O+</option>
                                <option value="O-" <c:if test="${patient.bloodType == 'O-'}">selected</c:if>>O-</option>
                            </select>
                        </div>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="allergies">Allergies</label>
                    <textarea class="form-control" id="allergies" name="allergies" rows="2"
                              placeholder="List any known allergies"><c:out value='${patient.allergies}' /></textarea>
                </div>
                
                <div class="form-group">
                    <label for="medicalHistory">Medical History</label>
                    <textarea class="form-control" id="medicalHistory" name="medicalHistory" rows="3"
                              placeholder="Enter medical history details"><c:out value='${patient.medicalHistory}' /></textarea>
                </div>
                
                <div class="action-buttons">
                    <button type="submit" class="btn btn-submit text-white">
                        <c:if test="${patient == null}">
                            <i class="fas fa-save"></i> Save Patient
                        </c:if>
                        <c:if test="${patient != null}">
                            <i class="fas fa-sync-alt"></i> Update Patient
                        </c:if>
                    </button>
                    <button type="button" onclick="window.history.back()" class="btn btn-cancel text-white">
                        <i class="fas fa-arrow-left"></i> Cancel
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>
</body>
</html>