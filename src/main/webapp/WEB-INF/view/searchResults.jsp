<%-- /WEB-INF/view/searchResults.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Search Results - Guitar Scales</title>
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
        
        .search-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 60px 0 40px;
            margin-bottom: 40px;
        }
        
        .search-header h1 {
            font-weight: 800;
            font-size: 2rem;
        }
        
        .search-box {
            max-width: 600px;
            margin: 0 auto;
        }
        
        .search-box input {
            border: none;
            padding: 15px 20px;
            border-radius: 50px;
            font-size: 1rem;
        }
        
        .search-box button {
            border-radius: 50px;
            padding: 15px 30px;
            background: #1a1c2e;
            border: none;
        }
        
        .result-card {
            background: white;
            border-radius: 16px;
            padding: 20px;
            margin-bottom: 20px;
            transition: all 0.3s ease;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }
        
        .result-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }
        
        .result-title {
            font-size: 1.1rem;
            font-weight: 700;
            margin-bottom: 8px;
        }
        
        .result-title a {
            color: #1a1c2e;
            text-decoration: none;
        }
        
        .result-title a:hover {
            color: #667eea;
        }
        
        .result-meta {
            font-size: 0.8rem;
            color: #718096;
            margin-bottom: 8px;
        }
        
        .result-description {
            font-size: 0.85rem;
            color: #4a5568;
            line-height: 1.5;
        }
        
        .badge-category {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 0.7rem;
            font-weight: 600;
            margin-right: 10px;
        }
        
        .badge-topic { background: #e0f2fe; color: #0284c7; }
        .badge-section { background: #dcfce7; color: #16a34a; }
        .badge-item { background: #fef3c7; color: #d97706; }
        .badge-progression { background: #e9d8fd; color: #6b21a5; }
        
        .highlight {
            background: #fef3c7;
            padding: 0 2px;
            border-radius: 4px;
        }
        
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            background: white;
            border-radius: 20px;
        }
        
        footer {
            background: #1a1c2e;
            color: white;
            padding: 30px 0;
            margin-top: 60px;
        }
        
        .section-title {
            font-size: 1.5rem;
            font-weight: 700;
            margin: 30px 0 20px;
            color: #1a1c2e;
            display: flex;
            align-items: center;
            gap: 10px;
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
        <form class="d-flex ms-auto" action="search" method="get">
            <input class="form-control me-2" type="search" name="q" value="${fn:escapeXml(searchQuery)}" placeholder="Search topics, scales, songs..." style="width: 300px; border-radius: 50px;">
            <button class="btn btn-primary" type="submit" style="border-radius: 50px;">
                <i class="fas fa-search"></i>
            </button>
        </form>
        <c:if test="${not empty sessionScope.user}">
            <a href="home" class="btn btn-outline-secondary ms-2">
                <i class="fas fa-home"></i> Back
            </a>
        </c:if>
    </div>
</nav>

<!-- Search Header -->
<div class="search-header">
    <div class="container text-center">
        <h1><i class="fas fa-search"></i> Search Results</h1>
        <p class="lead">Found ${totalResults} result(s) for "${fn:escapeXml(searchQuery)}"</p>
    </div>
</div>

<div class="container">
    
    <!-- Topics Results -->
    <c:if test="${not empty topics}">
        <div class="section-title">
            <i class="fas fa-book" style="color: #667eea;"></i>
            Topics (${fn:length(topics)})
        </div>
        <c:forEach var="topic" items="${topics}">
            <div class="result-card">
                <span class="badge-category badge-topic">TOPIC</span>
                <div class="result-title">
                    <a href="topicDetails?topicId=${topic.topicId}">${topic.title}</a>
                </div>
                <div class="result-description">
                    ${topic.description != null ? topic.description : 'No description available'}
                </div>
                <div class="result-meta mt-2">
                    <i class="fas fa-user"></i> Created by: ${topic.userName}
                </div>
            </div>
        </c:forEach>
    </c:if>
    
    <!-- Sections Results -->
    <c:if test="${not empty sections}">
        <div class="section-title">
            <i class="fas fa-layer-group" style="color: #48bb78;"></i>
            Sections (${fn:length(sections)})
        </div>
        <c:forEach var="section" items="${sections}">
            <div class="result-card">
                <span class="badge-category badge-section">SECTION</span>
                <div class="result-title">
                    <a href="topicDetails?topicId=${section.topicTopicId}">${section.title}</a>
                </div>
                <div class="result-meta">
                    <i class="fas fa-folder-open"></i> Part of: ${section.topicTitle} 
                    <span class="badge bg-info ms-2">${section.contentType}</span>
                </div>
            </div>
        </c:forEach>
    </c:if>
    
    <!-- Items Results -->
    <c:if test="${not empty items}">
        <div class="section-title">
            <i class="fas fa-music" style="color: #ed8936;"></i>
            Lessons & Exercises (${fn:length(items)})
        </div>
        <c:forEach var="item" items="${items}">
            <div class="result-card">
                <span class="badge-category badge-item">LESSON</span>
                <div class="result-title">
                    <a href="topicDetails?topicId=${item.sectionSectionId}">${item.name}</a>
                </div>
                <div class="result-meta">
                    <i class="fas fa-layer-group"></i> In: ${item.sectionTitle}
                </div>
                <c:if test="${not empty item.notes}">
                    <div class="result-description">
                        <i class="fas fa-lightbulb text-warning"></i> ${fn:substring(item.notes, 0, 100)}${fn:length(item.notes) > 100 ? '...' : ''}
                    </div>
                </c:if>
                <c:if test="${not empty item.tabSnippet}">
                    <div class="result-description mt-2">
                        <small class="text-muted"><i class="fas fa-code"></i> Tab available</small>
                    </div>
                </c:if>
            </div>
        </c:forEach>
    </c:if>
    
    <!-- Progressions Results -->
    <c:if test="${not empty progressions}">
        <div class="section-title">
            <i class="fas fa-chart-line" style="color: #9f7aea;"></i>
            Chord Progressions (${fn:length(progressions)})
        </div>
        <c:forEach var="prog" items="${progressions}">
            <div class="result-card">
                <span class="badge-category badge-progression">PROGRESSION</span>
                <div class="result-title">
                    ${prog.formula}
                    <c:if test="${not empty prog.exampleKey}">
                        <span class="badge bg-secondary">Key: ${prog.exampleKey}</span>
                    </c:if>
                </div>
                <c:if test="${not empty prog.exampleSong}">
                    <div class="result-meta">
                        <i class="fas fa-music"></i> Example: ${prog.exampleSong}
                    </div>
                </c:if>
                <div class="result-meta">
                    <i class="fas fa-layer-group"></i> In section: ${prog.sectionTitle}
                </div>
            </div>
        </c:forEach>
    </c:if>
    
    <!-- No Results -->
    <c:if test="${empty topics and empty sections and empty items and empty progressions}">
        <div class="empty-state">
            <i class="fas fa-frown fa-4x text-muted mb-3"></i>
            <h3>No results found</h3>
            <p class="text-muted">We couldn't find anything matching "${fn:escapeXml(searchQuery)}"</p>
            <p class="text-muted">Try different keywords or browse our topics below</p>
            <a href="home" class="btn btn-primary mt-3">
                <i class="fas fa-book-open"></i> Browse All Topics
            </a>
        </div>
    </c:if>
    
</div>

<!-- Footer -->
<footer>
    <div class="container text-center">
        <p>🎸 “Practice scales daily, master songs forever.” 🎶</p>
        <small>&copy; 2026 Guitar Scales Cheatsheet Project | All rights reserved</small>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>