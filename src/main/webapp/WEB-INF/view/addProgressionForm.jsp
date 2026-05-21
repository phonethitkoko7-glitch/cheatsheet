<%-- /WEB-INF/view/addProgressionForm.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Chord Progression</title>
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
                    <h4 class="mb-0"><i class="fas fa-chart-line"></i> Add Chord Progression</h4>
                </div>
                <div class="card-body">
                    
                    <form action="${pageContext.request.contextPath}/progression" method="post">
                        <input type="hidden" name="action" value="add">
                        
                        <div class="mb-3">
                            <label for="formula" class="form-label">Chord Formula *</label>
                            <input type="text" class="form-control" id="formula" name="formula" 
                                   placeholder="e.g., I-IV-V, ii-V-I, I-V-vi-IV" required>
                            <small class="text-muted">Roman numerals for chord progression</small>
                        </div>
                        
                        <div class="mb-3">
                            <label for="exampleKey" class="form-label">Example Key</label>
                            <select class="form-select" id="exampleKey" name="exampleKey">
                                <option value="">Select key...</option>
                                <option value="C">C Major</option>
                                <option value="G">G Major</option>
                                <option value="D">D Major</option>
                                <option value="A">A Major</option>
                                <option value="E">E Major</option>
                                <option value="Am">A Minor</option>
                                <option value="Em">E Minor</option>
                                <option value="Dm">D Minor</option>
                            </select>
                        </div>
                        
                        <div class="mb-3">
                            <label for="exampleSong" class="form-label">Example Song</label>
                            <input type="text" class="form-control" id="exampleSong" name="exampleSong" 
                                   placeholder="e.g., Johnny B. Goode, Let It Be, Wonderwall">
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
                        
                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-secondary">Cancel</a>
                            <button type="submit" class="btn btn-success">Add Progression</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>