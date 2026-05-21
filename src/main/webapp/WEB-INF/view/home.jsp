<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Guitar Scales Cheatsheet | Learn Scales & Chords</title>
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

        /* Hero Section */
        .hero-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 60px 0;
            text-align: center;
            margin-bottom: 40px;
        }

        .hero-section h1 {
            font-size: 2.5rem;
            font-weight: 800;
            margin-bottom: 15px;
        }

        .hero-section p {
            font-size: 1.1rem;
            opacity: 0.95;
        }

        /* Section Header */
        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: baseline;
            margin-bottom: 30px;
            flex-wrap: wrap;
            gap: 15px;
        }

        .section-header h2 {
            font-size: 1.8rem;
            font-weight: 700;
            color: #1a1c2e;
            margin: 0;
        }

        /* Cheatsheet Cards */
        .cheatsheet-card {
            transition: transform 0.3s ease, opacity 0.6s ease;
            border-radius: 24px;
            border: none;
            background: white;
            box-shadow: 0 8px 20px rgba(0,0,0,0.05);
            height: 100%;
        }
        .cheatsheet-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
        }
        .cheatsheet-card .card-body {
            padding: 2rem 1.5rem;
        }
        .cheatsheet-card i {
            margin-bottom: 1rem;
        }
        .cheatsheet-card h5 {
            font-weight: 700;
            margin: 0.5rem 0;
        }

        /* Topic Card */
        .topic-card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            height: 100%;
            display: flex;
            flex-direction: column;
            opacity: 0;
            transform: translateY(30px);
        }

        .topic-card.animate-in {
            opacity: 1;
            transform: translateY(0);
        }

        .topic-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 30px rgba(0,0,0,0.12);
        }

        .card-image {
            height: 160px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
        }

        .card-image i {
            font-size: 4rem;
            color: rgba(255,255,255,0.9);
        }

        .badge-new {
            position: absolute;
            top: 12px;
            right: 12px;
            background: #ff6b6b;
            color: white;
            padding: 4px 12px;
            border-radius: 30px;
            font-size: 11px;
            font-weight: 700;
        }

        .card-content {
            padding: 24px;
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        .card-content h3 {
            font-size: 1.3rem;
            font-weight: 700;
            color: #1a1c2e;
            margin-bottom: 10px;
        }

        .card-content p {
            font-size: 0.9rem;
            color: #5a6e8a;
            line-height: 1.5;
            margin-bottom: 20px;
            flex: 1;
        }

        .btn-start {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            padding: 8px 20px;
            border-radius: 40px;
            color: white;
            font-weight: 600;
            font-size: 0.85rem;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            width: fit-content;
            text-decoration: none;
        }

        .btn-start:hover {
            transform: scale(1.02);
            box-shadow: 0 6px 14px rgba(102,126,234,0.4);
            color: white;
        }

        /* Premium Lesson Card */
        .premium-lesson-card {
            background: white;
            border-radius: 24px;
            overflow: hidden;
            transition: all 0.4s cubic-bezier(0.2, 0.9, 0.4, 1.1);
            box-shadow: 0 6px 14px rgba(0,0,0,0.04);
            border: 1px solid rgba(0,0,0,0.03);
            height: 100%;
            display: flex;
            flex-direction: column;
            opacity: 0;
            transform: translateY(30px);
        }

        .premium-lesson-card.animate-in {
            opacity: 1;
            transform: translateY(0);
        }

        .premium-lesson-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 25px 35px rgba(0,0,0,0.1);
        }

        .lesson-badge {
            position: absolute;
            top: 16px;
            right: 16px;
            display: flex;
            gap: 8px;
            z-index: 10;
        }

        .badge-hot {
            background: linear-gradient(135deg, #ff6b6b, #ee5a24);
            color: white;
            padding: 4px 12px;
            border-radius: 40px;
            font-size: 0.7rem;
            font-weight: 700;
        }

        .badge-difficulty {
            padding: 4px 12px;
            border-radius: 40px;
            font-size: 0.7rem;
            font-weight: 600;
        }

        .badge-difficulty.easy {
            background: #dcfce7;
            color: #16a34a;
        }

        .badge-difficulty.intermediate {
            background: #fef3c7;
            color: #d97706;
        }

        .lesson-header {
            padding: 28px 20px 16px;
            display: flex;
            align-items: center;
            gap: 15px;
            border-bottom: 1px solid #edf2f7;
        }

        .lesson-icon-wrapper {
            width: 52px;
            height: 52px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 18px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .lesson-icon-wrapper i {
            font-size: 1.6rem;
            color: white;
        }

        .lesson-header h4 {
            font-size: 1.2rem;
            font-weight: 700;
            color: #1a1c2e;
            margin: 0;
            line-height: 1.3;
        }

        .tab-preview-wrapper {
            margin: 16px 20px;
            background: #1e293b;
            border-radius: 20px;
            overflow: hidden;
        }

        .tab-header {
            background: #0f172a;
            padding: 8px 16px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 0.7rem;
            color: #94a3b8;
        }

        .tab-header span i {
            color: #4ade80;
            margin-right: 6px;
        }

        .btn-copy-tab {
            background: rgba(255,255,255,0.08);
            border: none;
            color: #cbd5e1;
            padding: 4px 10px;
            border-radius: 30px;
            font-size: 0.7rem;
            transition: 0.2s;
        }

        .btn-copy-tab:hover {
            background: rgba(255,255,255,0.2);
            color: white;
        }

        .tab-snippet {
            padding: 16px;
            color: #4ade80;
            font-family: 'Courier New', monospace;
            font-size: 0.7rem;
            line-height: 1.5;
            overflow-x: auto;
            white-space: pre;
            background: #0f172a;
        }

        .empty-tab-placeholder {
            margin: 16px 20px;
            background: #f1f5f9;
            border-radius: 20px;
            min-height: 90px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #64748b;
            font-size: 0.75rem;
            gap: 8px;
            border: 1px dashed #cbd5e1;
        }

        .lesson-meta {
            padding: 12px 20px;
            display: flex;
            gap: 20px;
            border-bottom: 1px solid #edf2f7;
        }

        .meta-item {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 0.75rem;
            color: #475569;
        }

        .meta-item i {
            color: #667eea;
            width: 16px;
        }

        .notes-preview {
            margin: 16px 20px;
            padding: 12px 14px;
            background: #fef9e3;
            border-radius: 16px;
            font-size: 0.75rem;
            color: #b45309;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .notes-preview i {
            color: #f59e0b;
            font-size: 1rem;
        }

        .empty-notes-placeholder {
            margin: 16px 20px;
            padding: 12px 14px;
            background: #f8fafc;
            border-radius: 16px;
            font-size: 0.75rem;
            color: #94a3b8;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            border: 1px dashed #cbd5e1;
        }

        .lesson-progress {
            padding: 12px 20px;
        }

        .progress-label {
            display: flex;
            justify-content: space-between;
            font-size: 0.7rem;
            color: #475569;
            margin-bottom: 6px;
        }

        .progress-bar-custom {
            height: 5px;
            background: #e2e8f0;
            border-radius: 10px;
            overflow: hidden;
        }

        .progress-fill {
            height: 100%;
            background: linear-gradient(90deg, #667eea, #764ba2);
            border-radius: 10px;
        }

        .lesson-action {
            margin-top: auto;
            padding: 8px 20px 24px;
        }

        .btn-practice {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            width: 100%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-decoration: none;
            padding: 12px;
            border-radius: 60px;
            font-weight: 600;
            font-size: 0.85rem;
            transition: 0.2s;
        }

        .btn-practice:hover {
            transform: scale(1.02);
            box-shadow: 0 6px 14px rgba(102,126,234,0.3);
            color: white;
        }

        /* Tip Cards */
        .premium-tip-card {
            background: white;
            border-radius: 24px;
            padding: 28px;
            display: flex;
            gap: 20px;
            transition: 0.3s;
            box-shadow: 0 8px 20px rgba(0,0,0,0.04);
            height: 100%;
            opacity: 0;
            transform: translateY(30px);
        }

        .premium-tip-card.animate-in {
            opacity: 1;
            transform: translateY(0);
        }

        .premium-tip-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.08);
        }

        .tip-icon-wrapper {
            width: 64px;
            height: 64px;
            background: linear-gradient(135deg, #fef3c7, #fde68a);
            border-radius: 24px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .tip-icon-wrapper i {
            font-size: 2rem;
            color: #d97706;
        }

        .tip-icon-wrapper.purple {
            background: linear-gradient(135deg, #e9d8fd, #d8b4fe);
        }

        .tip-icon-wrapper.purple i {
            color: #7c3aed;
        }

        .tip-content {
            flex: 1;
        }

        .tip-content h5 {
            font-size: 1.2rem;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .tip-content p {
            color: #475569;
            line-height: 1.5;
        }

        .stats-bar {
            height: 5px;
            background: #e2e8f0;
            border-radius: 10px;
            overflow: hidden;
            margin: 12px 0 6px;
        }

        .stats-fill {
            height: 100%;
            background: #48bb78;
            border-radius: 10px;
        }

        .quote-author {
            margin-top: 12px;
            font-size: 0.85rem;
            color: #667eea;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            background: white;
            border-radius: 28px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.03);
        }

        footer {
            background: #0f172a;
            color: #e2e8f0;
            padding: 48px 0;
            margin-top: 60px;
        }

        @media (max-width: 768px) {
            .hero-section h1 { font-size: 1.8rem; }
            .section-header h2 { font-size: 1.5rem; }
            .premium-tip-card { flex-direction: column; text-align: center; align-items: center; }
            .tip-icon-wrapper { margin-bottom: 8px; }
            .lesson-header { flex-direction: column; text-align: center; }
        }
    </style>
    <script>
        function copyTabContent(lessonName) {
            alert(`✨ Tab snippet for "${lessonName}" copied to clipboard!`);
        }

        // Intersection Observer for animations
        document.addEventListener("DOMContentLoaded", () => {
            const animatedElements = document.querySelectorAll('.topic-card, .premium-lesson-card, .premium-tip-card, .cheatsheet-card');
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.classList.add('animate-in');
                        observer.unobserve(entry.target);
                    }
                });
            }, { threshold: 0.15, rootMargin: "0px 0px -20px 0px" });
            
            animatedElements.forEach(el => observer.observe(el));
            
            // manually add initial class for cards that might be already visible?
            document.querySelectorAll('.cheatsheet-card').forEach(card => card.classList.add('animate-in'));
        });
    </script>
</head>
<body>

<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home">
            <i class="fas fa-guitar"></i> Guitar Scales Cheatsheet
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        
        <div class="collapse navbar-collapse" id="navbarNav">
            <form class="mx-auto" action="search" method="get" style="flex: 1; max-width: 460px;">
                <div class="input-group" style="border-radius: 60px; overflow: hidden; box-shadow: 0 2px 6px rgba(0,0,0,0.05);">
                    <input class="form-control" type="search" name="q" 
                           placeholder="Search scales, songs, chord progressions..." 
                           style="border: none; padding: 12px 20px; background: #f8fafc;">
                    <button class="btn btn-primary" type="submit" 
                            style="border-radius: 0 60px 60px 0; padding: 0 28px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border: none;">
                        <i class="fas fa-search"></i>
                    </button>
                </div>
            </form>
            
            <div class="d-flex align-items-center gap-2 mt-3 mt-lg-0">
                <span class="text-dark me-1">
                    <i class="fas fa-user-circle"></i> ${sessionScope.user.name}
                </span>
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-sm btn-outline-danger">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<div class="hero-section">
    <div class="container">
        <h1>Welcome ${sessionScope.user.name}! 🎸</h1>
        <p>Choose a topic to start learning guitar scales, chords, and progressions.</p>
    </div>
</div>

<div class="container">
    <!-- 3 Main Actions: Public / My / Create Cheatsheet -->
    <div class="row g-4 mb-5">
        <div class="col-md-4">
            <div class="card cheatsheet-card text-center h-100">
                <div class="card-body">
                    <i class="fas fa-file-alt fa-3x text-primary mb-3"></i>
                    <h5 class="card-title">Public Cheatsheet</h5>
                    <p class="card-text text-secondary">View all scales in one printable page</p>
                    <a href="cheatsheet-public.jsp" class="btn btn-primary rounded-pill px-4">View →</a>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card cheatsheet-card text-center h-100">
                <div class="card-body">
                    <i class="fas fa-star fa-3x" style="background: linear-gradient(135deg, #667eea, #764ba2); -webkit-background-clip: text; -webkit-text-fill-color: transparent;"></i>
                    <h5 class="card-title">My Cheatsheets</h5>
                    <p class="card-text text-secondary">View and manage your custom cheatsheets</p>
                    <a href="my-cheatsheets" class="btn rounded-pill px-4" style="background: linear-gradient(135deg, #667eea, #764ba2); color: white;">View →</a>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card cheatsheet-card text-center h-100">
                <div class="card-body">
                    <i class="fas fa-plus-circle fa-3x text-info mb-3"></i>
                    <h5 class="card-title">Create Cheatsheet</h5>
                    <p class="card-text text-secondary">Build your custom reference guide</p>
                    <a href="create-cheatsheet" class="btn btn-info rounded-pill px-4">Create →</a>
                </div>
            </div>
        </div>
    </div>

    <!-- Topics Section -->
    <div id="topics" class="mt-4">
        <div class="section-header">
            <h2>📚 Choose a topic to start learning</h2>
        </div>
        
        <c:choose>
            <c:when test="${empty topics}">
                <div class="empty-state">
                    <i class="fas fa-folder-open fa-4x text-muted mb-3"></i>
                    <h3>No topics available yet</h3>
                    <p class="text-muted">Check back soon for new lessons!</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="row g-4">
                    <c:forEach var="topic" items="${topics}" varStatus="loop">
                        <div class="col-md-4">
                            <div class="topic-card">
                                <div class="card-image">
                                    <c:choose>
                                        <c:when test="${fn:contains(topic.title, 'Alternate')}"><i class="fas fa-hand-peace"></i></c:when>
                                        <c:when test="${fn:contains(topic.title, 'Blue')}"><i class="fas fa-music"></i></c:when>
                                        <c:when test="${fn:contains(topic.title, 'Chord')}"><i class="fas fa-chart-bar"></i></c:when>
                                        <c:when test="${fn:contains(topic.title, 'Pentatonic')}"><i class="fas fa-star"></i></c:when>
                                        <c:when test="${fn:contains(topic.title, 'Minor')}"><i class="fas fa-moon"></i></c:when>
                                        <c:when test="${fn:contains(topic.title, 'Major')}"><i class="fas fa-sun"></i></c:when>
                                        <c:otherwise><i class="fas fa-guitar"></i></c:otherwise>
                                    </c:choose>
                                    <c:if test="${loop.index < 3}"><span class="badge-new">New</span></c:if>
                                </div>
                                <div class="card-content">
                                    <h3>${topic.title}</h3>
                                    <p>${not empty topic.description ? fn:substring(topic.description, 0, 100) : 'No description available'}${fn:length(topic.description) > 100 ? '...' : ''}</p>
                                    <a href="${pageContext.request.contextPath}/topicDetails?topicId=${topic.topicId}" class="btn-start">
                                        Start Learning <i class="fas fa-arrow-right"></i>
                                    </a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
    
  <!-- Recently Added Lessons Section -->
<div id="recent" class="mt-5 pt-3">
    <div class="section-header">
        <div>
            <h2><i class="fas fa-clock" style="color: #667eea;"></i> Recently Added Lessons</h2>
            <p class="text-muted mt-2">Fresh content added weekly to help you master guitar</p>
        </div>
        <a href="all-lessons" class="view-all-btn">
            View all <i class="fas fa-arrow-right"></i>
        </a>
    </div>
    
    <c:choose>
        <c:when test="${empty items}">
            <div class="empty-state">
                <i class="fas fa-music fa-4x text-muted mb-3"></i>
                <h3>No lessons yet</h3>
                <p class="text-muted">New lessons coming soon!</p>
            </div>
        </c:when>
        <c:otherwise>
            <div class="row g-4">
                <c:forEach var="item" items="${items}" varStatus="loop" end="5">
                    <div class="col-lg-4 col-md-6">
                        <div class="simple-lesson-card">
                            <div class="card-header-simple">
                                <i class="fas fa-music"></i>
                                <c:if test="${loop.index < 3}">
                                    <span class="badge bg-primary">NEW</span>
                                </c:if>
                            </div>
                            <div class="card-body-simple">
                                <h4>${item.name}</h4>
                                <p class="text-muted small">
                                    <i class="fas fa-folder-open"></i> ${item.sectionTitle}
                                </p>
                                
                                <c:if test="${not empty item.tabSnippet}">
                                    <div class="tab-preview-dark">
                                        <pre class="tab-pre">${fn:substring(item.tabSnippet, 0, 100)}${fn:length(item.tabSnippet) > 100 ? '...' : ''}</pre>
                                    </div>
                                </c:if>
                                
                                <c:if test="${not empty item.notes}">
                                    <div class="notes-simple">
                                        <i class="fas fa-lightbulb"></i> ${fn:substring(item.notes, 0, 60)}...
                                    </div>
                                </c:if>
                                
                                <a href="topicDetails?topicId=${item.topicId}" class="btn-start-simple">
								    Start Learning <i class="fas fa-arrow-right"></i>
								</a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<style>
    .view-all-btn {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        background: white;
        padding: 8px 20px;
        border-radius: 40px;
        color: #667eea;
        text-decoration: none;
        font-weight: 600;
        font-size: 0.9rem;
        transition: all 0.3s ease;
        box-shadow: 0 2px 8px rgba(0,0,0,0.05);
    }
    .view-all-btn:hover {
        background: #667eea;
        color: white;
        transform: translateX(5px);
    }
    
    .simple-lesson-card {
        background: white;
        border-radius: 16px;
        overflow: hidden;
        transition: all 0.3s ease;
        box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        height: 100%;
    }
    .simple-lesson-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 20px rgba(0,0,0,0.1);
    }
    .card-header-simple {
        background: linear-gradient(135deg, #667eea, #764ba2);
        padding: 15px 20px;
        color: white;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    .card-body-simple {
        padding: 20px;
    }
    .card-body-simple h4 {
        font-size: 1.1rem;
        font-weight: 700;
        margin-bottom: 8px;
        color: #1a1c2e;
    }
    .tab-preview-dark {
        background: #1a1c2e;
        border-radius: 8px;
        padding: 12px;
        margin: 12px 0;
        overflow-x: auto;
    }
    .tab-pre {
        font-family: 'Courier New', monospace;
        font-size: 0.65rem;
        color: #68d391;
        margin: 0;
        white-space: pre;
        line-height: 1.4;
    }
    .notes-simple {
        background: #fef3c7;
        padding: 8px 12px;
        border-radius: 8px;
        font-size: 0.7rem;
        color: #92400e;
        margin: 10px 0;
    }
    .btn-start-simple {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        background: none;
        color: #667eea;
        text-decoration: none;
        font-weight: 600;
        font-size: 0.85rem;
        transition: all 0.2s;
        margin-top: 8px;
    }
    .btn-start-simple:hover {
        gap: 12px;
        color: #5a67d8;
    }
</style>
    
    <!-- Tips & Quote Section -->
    <div class="row g-4 mt-4 mb-5">
        <div class="col-md-6">
            <div class="premium-tip-card">
                <div class="tip-icon-wrapper"><i class="fas fa-lightbulb"></i></div>
                <div class="tip-content">
                    <h5>Daily Practice Tip</h5>
                    <p>Practice 15 minutes daily instead of 2 hours once a week. Consistency beats intensity!</p>
                    <div class="stats-bar"><div class="stats-fill" style="width: 60%;"></div></div>
                    <span>60% of users practice daily</span>
                </div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="premium-tip-card">
                <div class="tip-icon-wrapper purple"><i class="fas fa-guitar"></i></div>
                <div class="tip-content">
                    <h5>Quote of the Day</h5>
                    <p>"The notes you play are as important as the notes you don't play."</p>
                    <div class="quote-author"><i class="fas fa-user-circle"></i> Miles Davis</div>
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
        <small class="mt-3 d-block">&copy; 2026 Guitar Scales Cheatsheet Project | All rights reserved</small>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>