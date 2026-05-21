<%-- /WEB-INF/view/admin/users.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Management - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background: #f0f2f5; }
        .navbar { background: white !important; box-shadow: 0 2px 20px rgba(0,0,0,0.08); padding: 15px 0; }
        .navbar-brand { font-size: 1.5rem; font-weight: 800; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        .card { border-radius: 16px; overflow: hidden; }
        .table th { background: #f8f9fc; }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">
        <a class="navbar-brand" href="../dashboard">
            <i class="fas fa-guitar"></i> Guitar Scales Admin
        </a>
        <a href="../dashboard" class="btn btn-outline-secondary btn-sm">
            <i class="fas fa-arrow-left"></i> Back to Dashboard
        </a>
    </div>
</nav>

<div class="container mt-4">
    <div class="card shadow">
        <div class="card-header bg-dark text-white">
            <h4><i class="fas fa-users"></i> User Management</h4>
        </div>
        <div class="card-body">
            
            <!-- Stats -->
            <div class="row mb-4">
                <div class="col-md-4">
                    <div class="alert alert-info">
                        <strong>Total Users:</strong> ${fn:length(users)}
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="alert alert-success">
                        <strong>Admins:</strong> 
                        <c:set var="adminCount" value="0"/>
                        <c:forEach var="u" items="${users}">
                            <c:if test="${u.role == 'admin'}"><c:set var="adminCount" value="${adminCount + 1}"/></c:if>
                        </c:forEach>
                        ${adminCount}
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="alert alert-primary">
                        <strong>Learners:</strong> ${fn:length(users) - adminCount}
                    </div>
                </div>
            </div>
            
            <!-- Users Table -->
            <div class="table-responsive">
                <table class="table table-bordered table-hover">
                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Role</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="user" items="${users}">
                            <tr>
                                <td>${user.userId}</td>
                                <td>${user.name}</td>
                                <td>${user.email}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${user.role == 'admin'}">
                                            <span class="badge bg-danger"><i class="fas fa-crown"></i> Admin</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-primary"><i class="fas fa-user"></i> Learner</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <!-- Edit Button -->
                                    <button class="btn btn-sm btn-warning" data-bs-toggle="modal" data-bs-target="#editModal${user.userId}">
                                        <i class="fas fa-edit"></i> Edit
                                    </button>
                                    
                                    <!-- Delete Button (cannot delete yourself) -->
                                    <c:if test="${user.userId != sessionScope.user.userId}">
                                        <a href="../admin/users?action=delete&userId=${user.userId}" 
                                           class="btn btn-sm btn-danger"
                                           onclick="return confirm('Delete user ${user.name}? This cannot be undone.')">
                                            <i class="fas fa-trash"></i> Delete
                                        </a>
                                    </c:if>
                                    <c:if test="${user.userId == sessionScope.user.userId}">
                                        <span class="text-muted small ms-2">(You)</span>
                                    </c:if>
                                
    
                                <!-- Edit Modal -->
                                <div class="modal fade" id="editModal${user.userId}" tabindex="-1">
                                    <div class="modal-dialog modal-sm">
                                        <div class="modal-content">
                                            <form action="../admin/users" method="post">
                                                <input type="hidden" name="action" value="changeRole">
                                                <input type="hidden" name="userId" value="${user.userId}">
                                                <div class="modal-header bg-warning">
                                                    <h5 class="modal-title">Edit Role: ${user.name}</h5>
                                                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                                </div>
                                                <div class="modal-body">
                                                    <div class="mb-2">
                                                        <label>Name</label>
                                                        <input type="text" class="form-control" value="${user.name}" disabled>
                                                    </div>
                                                    <div class="mb-2">
                                                        <label>Email</label>
                                                        <input type="email" class="form-control" value="${user.email}" disabled>
                                                    </div>
                                                    <div class="mb-2">
                                                        <label>Role</label>
                                                        <select name="role" class="form-select">
                                                            <option value="learner" ${user.role == 'learner' ? 'selected' : ''}>📚 Learner</option>
                                                            <option value="admin" ${user.role == 'admin' ? 'selected' : ''}>👑 Admin</option>
                                                        </select>
                                                    </div>
                                                </div>
                                                <div class="modal-footer">
                                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                                                    <button type="submit" class="btn btn-warning">Save Changes</button>
                                                </div>
                                            </form>
                                        </div>
                                    </div>
                                </div>
                                
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
        
        <div class="card-footer">
            <a href="../dashboard" class="btn btn-secondary">← Back to Dashboard</a>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>