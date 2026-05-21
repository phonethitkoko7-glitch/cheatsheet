<%-- /WEB-INF/view/editSectionForm.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Section</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card">
                <div class="card-header bg-warning text-dark">
                    <h4 class="mb-0">Edit Section</h4>
                </div>
                <div class="card-body">
                    
                    <form action="${pageContext.request.contextPath}/section" method="post">
                        <input type="hidden" name="action" value="edit">
                        <input type="hidden" name="sectionId" value="${section.sectionId}">
                        
                        <div class="mb-3">
                            <label for="title" class="form-label">Section Title *</label>
                            <input type="text" class="form-control" id="title" name="title" 
                                   value="${section.title}" required>
                        </div>
                        
                        <div class="mb-3">
                            <label for="contentType" class="form-label">Content Type *</label>
                            <select class="form-select" id="contentType" name="contentType" required>
                                <option value="theory" ${section.contentType == 'theory' ? 'selected' : ''}>📖 Theory</option>
                                <option value="practice" ${section.contentType == 'practice' ? 'selected' : ''}>🎸 Practice</option>
                                <option value="reference" ${section.contentType == 'reference' ? 'selected' : ''}>📚 Reference</option>
                            </select>
                        </div>
                        
                        <div class="mb-3">
                            <label for="topicId" class="form-label">Select Topic *</label>
                            <select class="form-select" id="topicId" name="topicId" required>
                                <c:forEach var="topic" items="${topics}">
                                    <option value="${topic.topicId}" ${topic.topicId == section.topicTopicId ? 'selected' : ''}>
                                        ${topic.title}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        
                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-secondary">Cancel</a>
                            <button type="submit" class="btn btn-warning">Update Section</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>