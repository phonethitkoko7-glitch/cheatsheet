<%-- /WEB-INF/view/editProgressionForm.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Chord Progression</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card">
                <div class="card-header bg-warning text-dark">
                    <h4 class="mb-0"><i class="fas fa-edit"></i> Edit Chord Progression</h4>
                </div>
                <div class="card-body">
                    
                    <form action="${pageContext.request.contextPath}/progression" method="post">
                        <input type="hidden" name="action" value="edit">
                        <input type="hidden" name="progressionId" value="${progression.progressionId}">
                        
                        <div class="mb-3">
                            <label for="formula" class="form-label">Chord Formula *</label>
                            <input type="text" class="form-control" id="formula" name="formula" 
                                   value="${progression.formula}" required>
                        </div>
                        
                        <div class="mb-3">
                            <label for="exampleKey" class="form-label">Example Key</label>
                            <select class="form-select" id="exampleKey" name="exampleKey">
                                <option value="">Select key...</option>
                                <option value="C" ${progression.exampleKey == 'C' ? 'selected' : ''}>C Major</option>
                                <option value="G" ${progression.exampleKey == 'G' ? 'selected' : ''}>G Major</option>
                                <option value="D" ${progression.exampleKey == 'D' ? 'selected' : ''}>D Major</option>
                                <option value="A" ${progression.exampleKey == 'A' ? 'selected' : ''}>A Major</option>
                                <option value="E" ${progression.exampleKey == 'E' ? 'selected' : ''}>E Major</option>
                                <option value="Am" ${progression.exampleKey == 'Am' ? 'selected' : ''}>A Minor</option>
                                <option value="Em" ${progression.exampleKey == 'Em' ? 'selected' : ''}>E Minor</option>
                                <option value="Dm" ${progression.exampleKey == 'Dm' ? 'selected' : ''}>D Minor</option>
                            </select>
                        </div>
                        
                        <div class="mb-3">
                            <label for="exampleSong" class="form-label">Example Song</label>
                            <input type="text" class="form-control" id="exampleSong" name="exampleSong" 
                                   value="${progression.exampleSong}">
                        </div>
                        
                        <div class="mb-3">
                            <label for="sectionId" class="form-label">Select Section *</label>
                            <select class="form-select" id="sectionId" name="sectionId" required>
                                <c:forEach var="section" items="${sections}">
                                    <option value="${section.sectionId}" ${section.sectionId == progression.sectionSectionId ? 'selected' : ''}>
                                        ${section.title} (${section.contentType})
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        
                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-secondary">Cancel</a>
                            <button type="submit" class="btn btn-warning">Update Progression</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>