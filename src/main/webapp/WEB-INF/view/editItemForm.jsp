<%-- /WEB-INF/view/editItemForm.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Item</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card">
                <div class="card-header bg-warning text-dark">
                    <h4 class="mb-0">Edit Item</h4>
                </div>
                <div class="card-body">
                    
                    <form action="${pageContext.request.contextPath}/item" method="post">
                        <input type="hidden" name="action" value="edit">
                        <input type="hidden" name="itemId" value="${item.itemId}">
                        
                        <div class="mb-3">
                            <label for="name" class="form-label">Item Name *</label>
                            <input type="text" class="form-control" id="name" name="name" 
                                   value="${item.name}" required>
                        </div>
                        
                        <div class="mb-3">
                            <label for="sectionId" class="form-label">Select Section *</label>
                            <select class="form-select" id="sectionId" name="sectionId" required>
                                <c:forEach var="section" items="${sections}">
                                    <option value="${section.sectionId}" ${section.sectionId == item.sectionSectionId ? 'selected' : ''}>
                                        ${section.title} (${section.contentType})
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label for="tabSnippet" class="form-label">Tab Snippet</label>
                            <textarea class="form-control" id="tabSnippet" name="tabSnippet" rows="4">${item.tabSnippet}</textarea>
                        </div>
                        
                        <div class="mb-3">
                            <label for="notes" class="form-label">Tips & Notes</label>
                            <textarea class="form-control" id="notes" name="notes" rows="3">${item.notes}</textarea>
                        </div>
                        
                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-secondary">Cancel</a>
                            <button type="submit" class="btn btn-warning">Update Item</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>