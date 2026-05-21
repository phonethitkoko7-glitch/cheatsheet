<%-- /WEB-INF/view/topicDetails.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${topic.title} - Learn Guitar Scales</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background: #f5f5f5; }
        .topic-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 60px 0;
            margin-bottom: 40px;
        }
        .section-card {
            background: white;
            border-radius: 15px;
            margin-bottom: 30px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
        }
        .section-header {
            background: #4a5568;
            color: white;
            padding: 15px 20px;
            cursor: pointer;
        }
        .section-header h3 {
            margin: 0;
            font-size: 1.3rem;
            display: inline-block;
        }
        .toggle-icon { float: right; font-size: 1.2rem; }
        .section-content { padding: 20px; display: none; }
        .section-content.show { display: block; }
        .item-card {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            border-left: 4px solid #667eea;
        }
        .progression-card {
            background: #fef3c7;
            border-radius: 10px;
            margin-bottom: 10px;
            border-left: 4px solid #f59e0b;
        }
        .tab-snippet {
            background: #1a1c2e;
            color: #68d391;
            padding: 15px;
            border-radius: 8px;
            font-family: monospace;
            overflow-x: auto;
            margin: 15px 0;
        }
        .notes-box {
            background: #e0f2fe;
            border-left: 4px solid #0284c7;
            padding: 15px;
            border-radius: 8px;
            margin-top: 15px;
        }
        .badge-type {
            background: #667eea;
            color: white;
            padding: 3px 10px;
            border-radius: 20px;
            font-size: 12px;
            margin-left: 15px;
        }
        footer {
            background: #2d3748;
            color: white;
            padding: 20px 0;
            margin-top: 50px;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
    <div class="container">
        <a class="navbar-brand" href="home"><i class="fas fa-guitar"></i> Guitar Scales Cheatsheet</a>
        <div class="ms-auto">
            <a href="home" class="btn btn-outline-light btn-sm"><i class="fas fa-arrow-left"></i> Back to Topics</a>
        </div>
    </div>
</nav>

<div class="topic-header">
    <div class="container">
        <h1><i class="fas fa-book-open"></i> ${topic.title}</h1>
        <p class="lead mt-3">${topic.description != null ? topic.description : 'No description available'}</p>
    </div>
</div>

<div class="container mb-5">
    <c:choose>
        <c:when test="${empty sections}">
            <div class="alert alert-info text-center">No sections available for this topic yet.</div>
        </c:when>
        <c:otherwise>
            <c:forEach var="section" items="${sections}">
                <div class="section-card">
                    <div class="section-header" onclick="toggleSection(${section.sectionId})">
                        <h3><i class="fas ${section.contentType == 'theory' ? 'fa-book' : section.contentType == 'practice' ? 'fa-guitar' : 'fa-music'}"></i> ${section.title}</h3>
                        <span class="badge-type">${section.contentType}</span>
                        <span class="toggle-icon" id="toggleIcon_${section.sectionId}"><i class="fas fa-chevron-down"></i></span>
                    </div>
                    <div class="section-content" id="sectionContent_${section.sectionId}">
                        <c:set var="itemsKey" value="items_${section.sectionId}" />
                        <c:if test="${not empty requestScope[itemsKey]}">
                            <h5><i class="fas fa-music text-primary"></i> Learning Materials</h5>
                            <c:forEach var="item" items="${requestScope[itemsKey]}">
                                <div class="item-card">
                                    <h4 class="item-title">${item.name}</h4>
                                    <!-- NO diagramPath here! -->
                                    <c:if test="${not empty item.tabSnippet}">
                                        <div class="tab-snippet"><pre>${item.tabSnippet}</pre></div>
                                    </c:if>
                                    <c:if test="${not empty item.notes}">
                                        <div class="notes-box"><i class="fas fa-lightbulb"></i> <strong>Tips:</strong><br>${item.notes}</div>
                                    </c:if>
                                </div>
                            </c:forEach>
                        </c:if>
                        <c:set var="progressionsKey" value="progressions_${section.sectionId}" />
                        <c:if test="${not empty requestScope[progressionsKey]}">
                            <div class="mt-4">
                                <h5><i class="fas fa-chart-line text-warning"></i> Chord Progressions</h5>
                                <div class="row">
                                    <c:forEach var="prog" items="${requestScope[progressionsKey]}">
                                        <div class="col-md-6 mb-3">
                                            <div class="progression-card p-3">
                                                <div class="d-flex justify-content-between align-items-start">
                                                    <div>
                                                        <span class="badge bg-primary mb-2">${prog.formula}</span>
                                                        <c:if test="${not empty prog.exampleKey}"><span class="badge bg-secondary mb-2">Key: ${prog.exampleKey}</span></c:if>
                                                        <c:if test="${not empty prog.exampleSong}"><p class="mt-2 mb-0 small"><i class="fas fa-music"></i> <strong>Example:</strong> ${prog.exampleSong}</p></c:if>
                                                    </div>
                                                    <div>
                                                        <button class="btn btn-sm btn-outline-warning" onclick="playProgression('${prog.formula}', '${prog.exampleKey}')"><i class="fas fa-play"></i> Play</button>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </div>
                        </c:if>
                        <c:if test="${empty requestScope[itemsKey] and empty requestScope[progressionsKey]}">
                            <p class="text-muted text-center py-3">No content in this section yet.</p>
                        </c:if>
                    </div>
                </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>
</div>

<footer><div class="container text-center"><p>🎸 Practice scales daily, master songs forever.</p><small>&copy; 2026 Guitar Scales Cheatsheet Project</small></div></footer>

<script>
function toggleSection(sectionId) {
    const content = document.getElementById('sectionContent_' + sectionId);
    const icon = document.getElementById('toggleIcon_' + sectionId);
    content.classList.toggle('show');
    icon.innerHTML = content.classList.contains('show') ? '<i class="fas fa-chevron-up"></i>' : '<i class="fas fa-chevron-down"></i>';
}
function playProgression(formula, key) {
    alert(`🎵 Chord Progression: ${formula} in ${key || 'C'} major`);
}
document.addEventListener('DOMContentLoaded', function() {
    const firstSection = document.querySelector('.section-content');
    if (firstSection) {
        firstSection.classList.add('show');
        const firstIcon = document.querySelector('.toggle-icon i');
        if (firstIcon) firstIcon.className = 'fas fa-chevron-up';
    }
});
</script>
</body>
</html>