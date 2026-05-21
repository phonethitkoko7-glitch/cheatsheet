<%-- /WEB-INF/view/my-cheatsheets.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Cheatsheets - Guitar Scales</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * {
            font-family: 'Inter', sans-serif;
        }
        
        body { 
            background: #f0f2f5; 
            min-height: 100vh;
        }
        
        /* Navbar */
        .navbar {
            background: white !important;
            box-shadow: 0 2px 20px rgba(0,0,0,0.08);
            padding: 15px 0;
        }
        
        .navbar-brand {
            font-size: 1.5rem;
            font-weight: 800;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        /* My Cheatsheets Card */
        .cheatsheet-card {
            background: white;
            border-radius: 16px;
            padding: 20px;
            margin-bottom: 20px;
            transition: all 0.3s ease;
            border-left: 4px solid #667eea;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }
        
        .cheatsheet-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        }
        
        /* Public Cheatsheet Card */
        .public-card {
            background: white;
            border-radius: 12px;
            padding: 15px;
            margin-bottom: 12px;
            border-left: 3px solid #28a745;
            transition: all 0.2s ease;
        }
        
        .public-card:hover {
            transform: translateX(5px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        }
        
        .public-card a {
            text-decoration: none;
        }
        
        .public-card a:hover {
            text-decoration: underline;
        }
        
        .btn-action {
            margin: 0 3px;
        }
        
        /* Section Title */
        .section-title {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
            color: #1a1c2e;
        }
        
        /* Community Header */
        .community-header {
            background: linear-gradient(135deg, #28a745, #20c997);
            color: white;
        }
        
        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            background: white;
            border-radius: 16px;
        }
        
        /* Footer */
        footer {
            background: #1a1c2e;
            color: white;
            padding: 40px 0;
            margin-top: 60px;
            text-align: center;
        }
        
        @media (max-width: 768px) {
            .cheatsheet-card { padding: 15px; }
            .btn-action { margin: 3px; }
            .btn-group { display: flex; flex-wrap: wrap; gap: 5px; margin-top: 10px; }
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">
        <a class="navbar-brand" href="home">
            <i class="fas fa-guitar"></i> Guitar Scales Cheatsheet
        </a>
        <div class="d-flex">
            <a href="create-cheatsheet" class="btn btn-success btn-sm me-2">
                <i class="fas fa-plus"></i> Create
            </a>
            <a href="home" class="btn btn-outline-secondary btn-sm">
                <i class="fas fa-home"></i> Home
            </a>
        </div>
    </div>
</nav>

<div class="container mt-4">

    <!-- Success message after delete -->
    <c:if test="${param.deleted != null}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="fas fa-check-circle"></i> Cheatsheet deleted successfully!
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    
    <!-- Success message after update -->
    <c:if test="${param.updated != null}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="fas fa-check-circle"></i> Cheatsheet updated successfully!
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    
    <div class="row">
        
        <!-- LEFT COLUMN: My Personal Cheatsheets -->
        <div class="col-md-7">
            <div class="section-title">
                <i class="fas fa-star text-warning"></i>
                <span>My Cheatsheets</span>
            </div>
            
            <c:choose>
                <c:when test="${empty myCheatsheets}">
                    <div class="empty-state">
                        <i class="fas fa-folder-open fa-4x text-muted mb-3"></i>
                        <h4>No cheatsheets yet</h4>
                        <p class="text-muted">Create your first cheatsheet to get started!</p>
                        <a href="create-cheatsheet" class="btn btn-primary mt-2">
                            <i class="fas fa-plus"></i> Create Cheatsheet
                        </a>
                    </div>
                </c:when>
                <c:otherwise>
                    <c:forEach var="cs" items="${myCheatsheets}">
                        <div class="cheatsheet-card">
                            <div class="d-flex justify-content-between align-items-start flex-wrap">
                                <div class="flex-grow-1">
                                    <h5 class="mb-1">
                                        <i class="fas fa-file-alt text-primary"></i> ${cs.title}
                                    </h5>
                                    <p class="text-muted mb-2 small">
                                        ${cs.description != null ? fn:substring(cs.description, 0, 100) : 'No description'}
                                        ${fn:length(cs.description) > 100 ? '...' : ''}
                                    </p>
                                    <div class="mb-2">
                                        <c:if test="${cs.isPublic}">
                                            <span class="badge bg-success"><i class="fas fa-globe"></i> Public</span>
                                        </c:if>
                                        <c:if test="${not cs.isPublic}">
                                            <span class="badge bg-secondary"><i class="fas fa-lock"></i> Private</span>
                                        </c:if>
                                        <small class="text-muted ms-2">
                                            <i class="far fa-calendar-alt"></i> ${cs.createdAt}
                                        </small>
                                    </div>
                                </div>
                                <div class="btn-group">
                                    <a href="view-cheatsheet?id=${cs.cheatsheetId}" class="btn btn-sm btn-primary btn-action">
                                        <i class="fas fa-eye"></i> View
                                    </a>
                                    <a href="edit-cheatsheet?id=${cs.cheatsheetId}" class="btn btn-sm btn-warning btn-action">
                                        <i class="fas fa-edit"></i> Edit
                                    </a>
                                    <a href="print-cheatsheet?id=${cs.cheatsheetId}" class="btn btn-sm btn-success btn-action">
                                        <i class="fas fa-print"></i> Print
                                    </a>
                                    <form action="my-cheatsheets" method="post" style="display: inline;">
                                        <input type="hidden" name="action" value="deleteCheatsheet">
                                        <input type="hidden" name="cheatsheetId" value="${cs.cheatsheetId}">
                                        <button type="submit" class="btn btn-sm btn-danger btn-action" 
                                                onclick="return confirm('Delete this cheatsheet? All scales will be removed.')">
                                            <i class="fas fa-trash"></i> Delete
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
        
        <!-- RIGHT COLUMN: Community Cheatsheets (Public from other users) -->
        <div class="col-md-5">
            <div class="card shadow-sm border-0">
                <div class="card-header community-header">
                    <h5 class="mb-0"><i class="fas fa-globe"></i> Community Cheatsheets</h5>
                    <small>Discover cheatsheets shared by other guitarists</small>
                </div>
                <div class="card-body" style="max-height: 500px; overflow-y: auto;">
                    <c:choose>
                        <c:when test="${empty publicCheatsheets}">
                            <div class="text-center text-muted py-4">
                                <i class="fas fa-globe fa-2x mb-2"></i>
                                <p>No public cheatsheets yet.</p>
                                <small>Be the first to share your cheatsheet!</small>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="cs" items="${publicCheatsheets}">
                                <div class="public-card">
                                    <div class="d-flex justify-content-between align-items-start">
                                        <div class="flex-grow-1">
                                            <a href="view-cheatsheet?id=${cs.cheatsheetId}" class="text-decoration-none">
                                                <strong><i class="fas fa-file-alt text-success"></i> ${cs.title}</strong>
                                            </a>
                                            <div class="mt-1">
                                                <small class="text-muted">
                                                    <i class="fas fa-user-circle"></i> by ${cs.userName}
                                                </small>
                                                <br>
                                                <small class="text-muted">
                                                    <i class="far fa-calendar-alt"></i> ${cs.createdAt}
                                                </small>
                                            </div>
                                            <c:if test="${not empty cs.description}">
                                                <p class="small text-muted mt-1 mb-0">
                                                    ${fn:substring(cs.description, 0, 80)}${fn:length(cs.description) > 80 ? '...' : ''}
                                                </p>
                                            </c:if>
                                        </div>
                                        <a href="view-cheatsheet?id=${cs.cheatsheetId}" class="btn btn-sm btn-outline-success ms-2">
                                            <i class="fas fa-eye"></i> View
                                        </a>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
            
            <!-- Tips Card -->
            <div class="card shadow-sm mt-3 border-0">
                <div class="card-header bg-info text-white">
                    <h5 class="mb-0"><i class="fas fa-lightbulb"></i> Pro Tips</h5>
                </div>
                <div class="card-body">
                    <ul class="small mb-0">
                        <li>📌 Create cheatsheets for specific topics</li>
                        <li>📌 Add your favorite scales to each cheatsheet</li>
                        <li>📌 Make cheatsheets <strong>PUBLIC</strong> to share with the community</li>
                        <li>📌 Print cheatsheets for offline practice</li>
                        <li>📌 Discover other guitarists' cheatsheets</li>
                    </ul>
                </div>
            </div>
        </div>
        
    </div>
</div>

<!-- Footer -->
<footer>
    <div class="container text-center">
        <p class="mb-0">🎸 “Practice scales daily, master songs forever.” 🎶</p>
        <div class="mt-3">
            <a href="#" class="text-white me-3"><i class="fab fa-twitter"></i></a>
            <a href="#" class="text-white me-3"><i class="fab fa-instagram"></i></a>
            <a href="#" class="text-white me-3"><i class="fab fa-facebook"></i></a>
            <a href="#" class="text-white"><i class="fab fa-youtube"></i></a>
        </div>
        <small class="mt-3 d-block">&copy; 2026 Guitar Scales Cheatsheet Project | Share & Learn</small>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Animate cards on scroll
    const observerOptions = { threshold: 0.2 };
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.style.opacity = '1';
                entry.target.style.transform = 'translateY(0)';
            }
        });
    }, observerOptions);
    
    document.querySelectorAll('.cheatsheet-card, .public-card').forEach(el => {
        el.style.opacity = '0';
        el.style.transform = 'translateY(20px)';
        el.style.transition = 'all 0.5s ease';
        observer.observe(el);
    });
</script>
</body>
</html>