<%-- /WEB-INF/view/addSectionForm.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add New Section</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }
        .card {
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }
    </style>
</head>
<body>
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card">
                <div class="card-header bg-success text-white">
                    <h4 class="mb-0">Add New Section</h4>
                </div>
                <div class="card-body">
                    
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger">${error}</div>
                    </c:if>
                    
                    <form action="${pageContext.request.contextPath}/section" method="post">
                        <input type="hidden" name="action" value="add">
                        
                        <div class="mb-3">
                            <label for="title" class="form-label">Section Title *</label>
                            <input type="text" class="form-control" id="title" name="title" required>
                            <small class="text-muted">e.g., "Understanding Theory", "Practice Exercises"</small>
                        </div>
                        
                        <div class="mb-3">
                            <label for="contentType" class="form-label">Content Type *</label>
                            <select class="form-select" id="contentType" name="contentType" required>
                                <option value="">Select type...</option>
                                <option value="theory">📖 Theory</option>
                                <option value="practice">🎸 Practice</option>
                                <option value="reference">📚 Reference</option>
                            </select>
                        </div>
                        
                        <div class="mb-3">
                            <label for="topicId" class="form-label">Select Topic *</label>
                            <select class="form-select" id="topicId" name="topicId" required>
                                <option value="">Choose a topic...</option>
                                <c:forEach var="topic" items="${topics}">
                                    <option value="${topic.topicId}">${topic.title}</option>
                                </c:forEach>
                            </select>
                        </div>
                        
                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-secondary">Cancel</a>
                            <button type="submit" class="btn btn-success">Create Section</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>