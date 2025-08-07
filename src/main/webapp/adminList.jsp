<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin List</title>
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary-color: #4361ee;
            --secondary-color: #3f37c9;
            --accent-color: #4cc9f0;
            --danger-color: #f72585;
            --success-color: #4ad66d;
            --light-color: #f8f9fa;
            --dark-color: #212529;
            --gray-color: #6c757d;
            --shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            --border-radius: 8px;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f5f7fa;
            color: var(--dark-color);
            line-height: 1.6;
            padding: 0;
            margin: 0;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        
        header {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            padding: 20px 0;
            box-shadow: var(--shadow);
            margin-bottom: 30px;
        }
        
        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        h1 {
            font-size: 28px;
            font-weight: 600;
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
        }
        
        .button {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 10px 20px;
            border-radius: var(--border-radius);
            font-weight: 500;
            text-decoration: none;
            transition: all 0.3s ease;
            box-shadow: var(--shadow);
        }
        
        .button i {
            margin-right: 8px;
        }
        
        .button-primary {
            background-color: var(--primary-color);
            color: white;
        }
        
        .button-primary:hover {
            background-color: var(--secondary-color);
            transform: translateY(-2px);
        }
        
        .button-secondary {
            background-color: white;
            color: var(--primary-color);
            border: 1px solid var(--primary-color);
        }
        
        .button-secondary:hover {
            background-color: var(--light-color);
            transform: translateY(-2px);
        }
        
        .button-danger {
            background-color: var(--danger-color);
            color: white;
        }
        
        .button-danger:hover {
            background-color: #d1145a;
            transform: translateY(-2px);
        }
        
        .card {
            background-color: white;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            padding: 25px;
            margin-bottom: 30px;
        }
        
        .table-responsive {
            overflow-x: auto;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }
        
        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #e0e0e0;
        }
        
        th {
            background-color: var(--primary-color);
            color: white;
            font-weight: 500;
            text-transform: uppercase;
            font-size: 14px;
        }
        
        tr:hover {
            background-color: rgba(67, 97, 238, 0.05);
        }
        
        .action-link {
            display: inline-flex;
            align-items: center;
            padding: 6px 12px;
            border-radius: 4px;
            margin-right: 8px;
            transition: all 0.2s;
            font-size: 14px;
        }
        
        .edit-link {
            color: var(--primary-color);
            background-color: rgba(67, 97, 238, 0.1);
        }
        
        .edit-link:hover {
            background-color: rgba(67, 97, 238, 0.2);
            text-decoration: none;
        }
        
        .delete-link {
            color: var(--danger-color);
            background-color: rgba(247, 37, 133, 0.1);
        }
        
        .delete-link:hover {
            background-color: rgba(247, 37, 133, 0.2);
            text-decoration: none;
        }
        
        .status-badge {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
        }
        
        .status-active {
            background-color: rgba(74, 214, 109, 0.1);
            color: var(--success-color);
        }
        
        .status-inactive {
            background-color: rgba(108, 117, 125, 0.1);
            color: var(--gray-color);
        }
        
        .alert {
            padding: 15px;
            border-radius: var(--border-radius);
            margin-bottom: 20px;
            font-weight: 500;
        }
        
        .alert-danger {
            background-color: rgba(247, 37, 133, 0.1);
            color: var(--danger-color);
            border-left: 4px solid var(--danger-color);
        }
        
        .no-data {
            text-align: center;
            padding: 40px;
            color: var(--gray-color);
        }
        
        .no-data i {
            font-size: 50px;
            margin-bottom: 20px;
            color: #dee2e6;
        }
        
        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
            
            .action-buttons {
                width: 100%;
                flex-direction: column;
                gap: 10px;
            }
            
            .button {
                width: 100%;
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <header>
        <div class="container header-content">
            <h1><i class="fas fa-user-shield"></i> Admin Management</h1>
            <div class="action-buttons">
                <a href="${pageContext.request.contextPath}/admin/new" class="button button-primary">
                    <i class="fas fa-plus"></i> Add New Admin
                </a>
                <a href="${pageContext.request.contextPath}/adminDashboard.jsp" class="button button-secondary">
                    <i class="fas fa-arrow-left"></i> Back to Dashboard
                </a>
            </div>
        </div>
    </header>
    
    <main class="container">
        <c:if test="${not empty error}">
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-circle"></i> Error: <c:out value="${error}" />
            </div>
        </c:if>
        
        <div class="card">
            <div class="table-responsive">
                <c:choose>
                    <c:when test="${not empty admins}">
                        <table>
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Email</th>
                                    <th>Phone</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="admin" items="${admins}">
                                    <tr>
                                        <td><c:out value="${admin.id}" /></td>
                                        <td><c:out value="${admin.name}" /></td>
                                        <td><c:out value="${admin.email}" /></td>
                                        <td><c:out value="${admin.phone}" /></td>
                                        <td>
                                            <span class="status-badge status-active">
                                                <i class="fas fa-check-circle"></i> Active
                                            </span>
                                        </td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/admin/edit?id=${admin.id}" 
                                               class="action-link edit-link">
                                                <i class="fas fa-edit"></i> Edit
                                            </a>
                                            <a href="${pageContext.request.contextPath}/admin/delete?id=${admin.id}" 
                                               class="action-link delete-link" 
                                               onclick="return confirm('Are you sure you want to delete this admin?')">
                                                <i class="fas fa-trash-alt"></i> Delete
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:when>
                    <c:otherwise>
                        <div class="no-data">
                            <i class="fas fa-user-slash"></i>
                            <h3>No Admins Found</h3>
                            <p>There are currently no admin accounts in the system.</p>
                            <a href="${pageContext.request.contextPath}/admin/new" class="button button-primary">
                                <i class="fas fa-plus"></i> Add First Admin
                            </a>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </main>
</body>
</html>