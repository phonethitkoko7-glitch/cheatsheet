<%-- /WEB-INF/view/edit-cheatsheet.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Cheatsheet - Guitar Scales</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * { font-family: 'Inter', sans-serif; }
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 40px 0;
        }
        .edit-card {
            background: white;
            border-radius: 24px;
            border: none;
            overflow: hidden;
            box-shadow: 0 25px 50px -12px rgba(0,0,0,0.25);
        }
        .card-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 25px;
            text-align: center;
            border: none;
        }
        .card-header h3 {
            color: white;
            font-weight: 700;
            margin: 0;
        }
        .card-body { padding: 30px; }
        .form-label { font-weight: 600; color: #1a1c2e; }
        .form-control {
            border: 2px solid #eef2f6;
            border-radius: 12px;
            padding: 12px 16px;
            transition: all 0.3s;
        }
        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 4px rgba(102,126,234,0.1);
            outline: none;
        }
        .btn-save {
            background: linear-gradient(135deg, #667eea, #764ba2);
            border: none;
            padding: 12px;
            border-radius: 12px;
            font-weight: 600;
            width: 100%;
            color: white;
        }
        .btn-save:hover { transform: translateY(-2px); box-shadow: 0 10px 20px rgba(102,126,234,0.3); }
        .btn-cancel { background: #6c757d; color: white; }
        .btn-cancel:hover { background: #5a6268; }
    </style>
</head>
<body>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="edit-card">
                <div class="card-header">
                    <h3><i class="fas fa-edit"></i> Edit Cheatsheet</h3>
                </div>
                <div class="card-body">
                    
                    <c:if test="${param.error != null}">
                        <div class="alert alert-danger">Failed to update cheatsheet</div>
                    </c:if>
                    
                    <form action="edit-cheatsheet" method="post">
                        <input type="hidden" name="cheatsheetId" value="${cheatsheet.cheatsheetId}">
                        
                        <div class="mb-3">
                            <label class="form-label">Title</label>
                            <input type="text" name="title" class="form-control" 
                                   value="${cheatsheet.title}" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Description</label>
                            <textarea name="description" class="form-control" rows="3">${cheatsheet.description}</textarea>
                        </div>
                        
                        <div class="mb-3 form-check">
                            <input type="checkbox" name="isPublic" class="form-check-input" 
                                   value="true" id="isPublic" ${cheatsheet.isPublic ? 'checked' : ''}>
                            <label class="form-check-label" for="isPublic">
                                <i class="fas fa-globe"></i> Make this cheatsheet public (others can view)
                            </label>
                        </div>
                        
                        <div class="d-flex gap-2">
                            <a href="my-cheatsheets" class="btn btn-cancel w-50">Cancel</a>
                            <button type="submit" class="btn-save w-50">Save Changes</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>