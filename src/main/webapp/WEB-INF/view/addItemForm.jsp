<%-- /WEB-INF/view/addItemForm.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add New Item</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card">
                <div class="card-header bg-info text-white">
                    <h4 class="mb-0">Add New Learning Item</h4>
                </div>
                <div class="card-body">
                    
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger">${error}</div>
                    </c:if>
                    
                    <form action="${pageContext.request.contextPath}/item" method="post">
                        <input type="hidden" name="action" value="add">
                        
                        <div class="mb-3">
                            <label for="name" class="form-label">Item Name *</label>
                            <input type="text" class="form-control" id="name" name="name" 
                                   placeholder="e.g., C Major Scale Pattern" required>
                        </div>
                        
                        <div class="mb-3">
                            <label for="sectionId" class="form-label">Select Section *</label>
                            <select class="form-select" id="sectionId" name="sectionId" required>
                                <option value="">Choose a section...</option>
                                <c:forEach var="section" items="${sections}">
                                    <option value="${section.sectionId}">${section.title} (${section.contentType})</option>
                                </c:forEach>
                            </select>
                        </div>
                        
                        <div class="mb-3">
                            <label for="tabSnippet" class="form-label">Tab Snippet</label>
                            <textarea class="form-control" id="tabSnippet" name="tabSnippet" rows="4" 
                                      placeholder="e--0--1--3--
B--0--1--3--
G--0--2--4--
D--0--2--4--
A--0--2--4--
E--0--1--3--"></textarea>
                        </div>
                        
                        <div class="mb-3">
                            <label for="notes" class="form-label">Tips & Notes</label>
                            <textarea class="form-control" id="notes" name="notes" rows="3" 
                                      placeholder="Practice tips, fingering suggestions, or theory notes..."></textarea>
                        </div>
                        
                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-secondary">Cancel</a>
                            <button type="submit" class="btn btn-info">Create Item</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>