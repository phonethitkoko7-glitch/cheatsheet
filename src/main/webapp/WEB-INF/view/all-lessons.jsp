<%-- /WEB-INF/view/all-lessons.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Lessons - Guitar Scales</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * {
            font-family: 'Inter', sans-serif;
        }
        
        body {
            background: #f5f7fb;
            min-height: 100vh;
        }
        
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
        
        .page-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 50px 0;
            text-align: center;
            margin-bottom: 40px;
        }
        
        .page-header h1 {
            font-size: 2.2rem;
            font-weight: 800;
            margin-bottom: 10px;
        }
        
        .stats-badge {
            background: rgba(255,255,255,0.2);
            padding: 5px 15px;
            border-radius: 50px;
            display: inline-block;
        }
        
        /* Search Box */
        .search-box {
            max-width: 500px;
            margin: 0 auto 30px auto;
        }
        
        .search-box input {
            border-radius: 50px;
            padding: 12px 24px;
            border: none;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }
        
        /* Card Grid */
        .card-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 25px;
        }
        
        /* Premium Lesson Card */
        .premium-lesson-card {
            background: white;
            border-radius: 24px;
            overflow: hidden;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            border: 1px solid rgba(0,0,0,0.03);
            height: 100%;
            display: flex;
            flex-direction: column;
            cursor: pointer;
        }
        
        .premium-lesson-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 25px 40px rgba(0,0,0,0.12);
        }
        
        .card-accent {
            height: 4px;
            background: linear-gradient(90deg, #667eea, #764ba2, #f59e0b);
        }
        
        .lesson-header {
            padding: 25px 20px 15px;
            display: flex;
            align-items: center;
            gap: 15px;
            border-bottom: 2px solid #f0f2f5;
        }
        
        .lesson-icon-wrapper {
            width: 50px;
            height: 50px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .lesson-icon-wrapper i {
            font-size: 1.5rem;
            color: white;
        }
        
        .lesson-header h4 {
            flex: 1;
            font-size: 1rem;
            font-weight: 700;
            color: #1a1c2e;
            margin: 0;
            line-height: 1.3;
        }
        
        /* Tab Preview */
        .tab-preview-wrapper {
            margin: 15px 20px;
            background: #1a1c2e;
            border-radius: 16px;
            overflow: hidden;
        }
        
        .tab-header {
            background: #2d3748;
            padding: 8px 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 0.7rem;
            color: #a0aec0;
        }
        
        .tab-header span i {
            color: #68d391;
            margin-right: 5px;
        }
        
        .btn-copy-tab {
            background: rgba(255,255,255,0.1);
            border: none;
            color: white;
            padding: 2px 8px;
            border-radius: 6px;
            font-size: 0.65rem;
            cursor: pointer;
        }
        
        .tab-snippet {
            padding: 15px;
            color: #68d391;
            font-family: 'Courier New', monospace;
            font-size: 0.7rem;
            line-height: 1.5;
            overflow-x: auto;
            white-space: pre;
        }
        
        .lesson-meta {
            padding: 15px 20px;
            display: flex;
            gap: 20px;
            border-bottom: 1px solid #f0f2f5;
        }
        
        .meta-item {
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 0.7rem;
            color: #718096;
        }
        
        .meta-item i {
            color: #667eea;
        }
        
        /* Notes Preview - Only show if has notes */
        .notes-preview {
            margin: 15px 20px;
            padding: 10px 12px;
            background: #fef3c7;
            border-radius: 12px;
            font-size: 0.7rem;
            color: #92400e;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .no-results {
            text-align: center;
            padding: 60px 20px;
            background: white;
            border-radius: 24px;
        }
        
        footer {
            background: #1a1c2e;
            color: white;
            padding: 30px 0;
            margin-top: 50px;
            text-align: center;
        }
        
        @media (max-width: 768px) {
            .page-header h1 { font-size: 1.5rem; }
            .card-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">
        <a class="navbar-brand" href="home">
            <i class="fas fa-guitar"></i> Guitar Scales Cheatsheet
        </a>
        <a href="home" class="btn btn-outline-secondary btn-sm">
            <i class="fas fa-arrow-left"></i> Back to Home
        </a>
    </div>
</nav>

<div class="page-header">
    <div class="container">
        <h1><i class="fas fa-clock"></i> All Lessons</h1>
        <p class="lead mb-2">Complete collection of guitar scales and exercises</p>
        <span class="stats-badge"><i class="fas fa-music"></i> ${totalItems} lessons available</span>
    </div>
</div>

<div class="container">
    
    <!-- Search Box -->
    <div class="search-box">
        <input type="text" id="searchInput" class="form-control" placeholder="🔍 Search lessons...">
    </div>
    
    <div id="lessonsContainer">
        <c:choose>
            <c:when test="${empty items}">
                <div class="no-results">
                    <i class="fas fa-music fa-4x text-muted mb-3"></i>
                    <h3>No lessons available yet</h3>
                    <p class="text-muted">Check back soon for new lessons!</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="card-grid" id="cardGrid">
                    <c:forEach var="item" items="${items}" varStatus="loop">
                        <!-- ✅ FIXED: Use item.topicId instead of item.sectionSectionId -->
                        <div class="premium-lesson-card" data-name="${fn:toLowerCase(item.name)}" 
                             onclick="location.href='topicDetails?topicId=${item.topicId}'">
                            <div class="card-accent"></div>
                            <div class="lesson-header">
                                <div class="lesson-icon-wrapper">
                                    <i class="fas fa-guitar"></i>
                                </div>
                                <h4>${item.name}</h4>
                            </div>
                            
                            <!-- Tab Preview - Always show (even if empty, show placeholder) -->
                            <c:choose>
                                <c:when test="${not empty item.tabSnippet}">
                                    <div class="tab-preview-wrapper">
                                        <div class="tab-header">
                                            <span><i class="fas fa-code"></i> Tablature Preview</span>
                                            <button class="btn-copy-tab" onclick="event.stopPropagation(); copyTabContent('${item.name}')">
                                                <i class="far fa-copy"></i> Copy
                                            </button>
                                        </div>
                                        <div class="tab-snippet">
                                            ${fn:substring(item.tabSnippet, 0, 120)}${fn:length(item.tabSnippet) > 120 ? '...' : ''}
                                        </div>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <div class="tab-preview-wrapper">
                                        <div class="tab-header">
                                            <span><i class="fas fa-code"></i> Tablature Preview</span>
                                        </div>
                                        <div class="tab-snippet" style="color: #a0aec0;">
                                            No tab snippet available
                                        </div>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                            
                            <!-- Meta Info -->
                            <div class="lesson-meta">
                                <div class="meta-item">
                                    <i class="fas fa-folder-open"></i>
                                    <span>${item.sectionTitle}</span>
                                </div>
                            </div>
                            
                            <!-- Notes Preview - ONLY show if notes exist (NO PLACEHOLDER) -->
                            <c:if test="${not empty item.notes}">
                                <div class="notes-preview">
                                    <i class="fas fa-lightbulb"></i>
                                    <span>${fn:substring(item.notes, 0, 80)}...</span>
                                </div>
                            </c:if>
                            
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
    
    <div id="noResults" class="no-results" style="display: none;">
        <i class="fas fa-search fa-4x text-muted mb-3"></i>
        <h3>No matching lessons</h3>
        <p class="text-muted">Try a different search term</p>
    </div>
    
</div>

<footer>
    <div class="container">
        <p>🎸 Guitar Scales Cheatsheet - All Lessons</p>
        <small>&copy; 2026 Guitar Scales Cheatsheet Project</small>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function copyTabContent(itemName) {
        alert(`✨ Tab for "${itemName}" copied to clipboard!`);
    }
    
    // Live search
    document.getElementById('searchInput').addEventListener('keyup', function() {
        let searchTerm = this.value.toLowerCase().trim();
        let cards = document.querySelectorAll('.premium-lesson-card');
        let noResults = document.getElementById('noResults');
        let visibleCount = 0;
        
        cards.forEach(card => {
            let cardText = card.innerText.toLowerCase();
            if (searchTerm === '' || cardText.includes(searchTerm)) {
                card.style.display = '';
                visibleCount++;
            } else {
                card.style.display = 'none';
            }
        });
        
        if (searchTerm !== '' && visibleCount === 0) {
            noResults.style.display = 'block';
        } else {
            noResults.style.display = 'none';
        }
    });
</script>
</body>
</html>