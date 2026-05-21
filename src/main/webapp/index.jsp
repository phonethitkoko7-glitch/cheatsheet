<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="cheatsheet.persistance.DBConnection" %>
<%@ page import="cheatsheet.models.Topic" %>
<%@ page import="cheatsheet.models.Item" %>
<%@ page import="cheatsheet.persistance.TopicDAO" %>
<%@ page import="cheatsheet.persistance.ItemDAO" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<%
    // Load dynamic data from database
    List<Topic> latestTopics = new ArrayList<>();
    List<Item> previewItems = new ArrayList<>();
    int totalTopics = 0;
    int totalItems = 0;
    
    try {
        Connection conn = DBConnection.getConnection();
        TopicDAO topicDAO = new TopicDAO(conn);
        ItemDAO itemDAO = new ItemDAO(conn);
        
        List<Topic> allTopics = topicDAO.getAllTopics();
        totalTopics = allTopics.size();
        if (allTopics.size() > 6) {
            latestTopics = allTopics.subList(0, 6);
        } else {
            latestTopics = allTopics;
        }
        
        List<Item> allItems = itemDAO.getAllItems();
        totalItems = allItems.size();
        if (allItems.size() > 4) {
            previewItems = allItems.subList(0, 4);
        } else {
            previewItems = allItems;
        }
        
        request.setAttribute("latestTopics", latestTopics);
        request.setAttribute("previewItems", previewItems);
        request.setAttribute("totalTopics", totalTopics);
        request.setAttribute("totalItems", totalItems);
        
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Guitar Scales Cheatsheet | Learn Guitar Scales Online</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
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
        
        .hero {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 80px 20px 60px;
            text-align: center;
            color: white;
            margin-bottom: 50px;
        }
        
        .hero h2 {
            font-weight: 800;
            font-size: 3rem;
            margin-bottom: 20px;
        }
        
        .hero p {
            font-size: 1.2rem;
            opacity: 0.95;
        }
        
        /* Modern Topic Card */
        .topic-card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            box-shadow: 0 10px 25px -5px rgba(0,0,0,0.05), 0 8px 10px -6px rgba(0,0,0,0.02);
            height: 100%;
            cursor: pointer;
            position: relative;
        }
        
        .topic-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 25px 40px -12px rgba(0,0,0,0.25);
        }
        
        .card-header-gradient {
            height: 120px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .card-header-gradient i {
            font-size: 3.5rem;
            color: rgba(255,255,255,0.9);
            text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
        }
        
        .badge-new {
            position: absolute;
            top: 15px;
            right: 15px;
            background: #ff6b6b;
            color: white;
            padding: 4px 12px;
            border-radius: 30px;
            font-size: 0.7rem;
            font-weight: 700;
            letter-spacing: 0.5px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        
        .card-content {
            padding: 24px;
        }
        
        .card-content h3 {
            font-size: 1.35rem;
            font-weight: 700;
            color: #1a1c2e;
            margin-bottom: 12px;
        }
        
        .card-content p {
            font-size: 0.85rem;
            color: #718096;
            line-height: 1.6;
            margin-bottom: 20px;
        }
        
        .start-link {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.85rem;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        
        .start-link:hover {
            gap: 12px;
            color: #5a67d8;
        }
        
        /* Feature Box */
        .feature-box {
            background: white;
            border-radius: 20px;
            padding: 30px 20px;
            text-align: center;
            margin: 15px 0;
            height: 100%;
            transition: all 0.3s ease;
            box-shadow: 0 10px 25px -5px rgba(0,0,0,0.05);
        }
        
        .feature-box:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 30px -10px rgba(0,0,0,0.1);
        }
        
        .feature-icon {
            width: 70px;
            height: 70px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
        }
        
        .feature-icon i {
            font-size: 2rem;
            color: white;
        }
        
        .stat-number {
            font-size: 2.2rem;
            font-weight: 800;
            color: #667eea;
        }
        
        /* Scale Preview */
        .scale-preview {
            background: white;
            border-radius: 20px;
            padding: 20px;
            margin: 15px 0;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        
        .scale-preview:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
        }
        
        .tab-preview {
            background: #1a1c2e;
            color: #68d391;
            padding: 15px;
            border-radius: 12px;
            font-family: 'Courier New', monospace;
            font-size: 0.7rem;
            overflow-x: auto;
            white-space: pre;
            margin-top: 12px;
        }
        
        /* Testimonial */
        .testimonial {
            background: white;
            border-radius: 20px;
            padding: 30px;
            margin: 15px 0;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
        }
        
        .testimonial:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
        }
        
        .testimonial i.fa-star {
            color: #fbbf24;
            margin: 0 2px;
        }
        
        .testimonial-avatar {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
        }
        
        .testimonial-avatar i {
            font-size: 2rem;
            color: white;
        }
        
        .btn-custom {
            background: white;
            color: #667eea;
            padding: 14px 35px;
            border-radius: 50px;
            font-weight: 700;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .btn-custom:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
            color: #667eea;
        }
        
        footer {
            background: #1a1c2e;
            color: white;
            padding: 40px 0;
            margin-top: 60px;
        }
        
        .section-title {
            text-align: center;
            font-size: 2rem;
            font-weight: 800;
            color: #1a1c2e;
            margin: 50px 0 30px;
            position: relative;
        }
        
        .section-title:after {
            content: '';
            display: block;
            width: 60px;
            height: 4px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            margin: 15px auto 0;
            border-radius: 2px;
        }
        
        .text-white-50 {
            color: rgba(255,255,255,0.8);
        }
        
        /* Cheatsheet Cards */
        .cheatsheet-card {
            transition: transform 0.3s ease;
            border-radius: 16px;
            border: none;
        }
        .cheatsheet-card:hover {
            transform: translateY(-5px);
        }
    </style>
</head>
<body>

<c:if test="${param.logout != null}">
    <div class="alert alert-success text-center" style="position: fixed; top: 80px; right: 20px; z-index: 9999;">
        <i class="fas fa-check-circle"></i> You have been successfully logged out!
    </div>
    <script>
        setTimeout(function() {
            document.querySelector('.alert').style.display = 'none';
        }, 3000);
    </script>
</c:if>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">
        <a class="navbar-brand" href="#">
            <i class="fas fa-guitar"></i> Guitar Scales Cheatsheet
        </a>
        <div class="d-flex ms-auto">
            <a href="login" class="btn btn-outline-primary me-2">Login</a>
            <a href="register" class="btn btn-primary">Create Account</a>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<div class="hero">
    <div class="container">
        <h2>Welcome to Guitar Scales Cheatsheet</h2>
        <p class="lead">Your beginner-friendly guide to scales, chords, and progressions.</p>
    </div>
</div>

<!-- Cheatsheet Cards Section - ONLY ONE! -->
<div class="container mt-5">
    <div class="row">
        <div class="col-md-4">
            <div class="card text-center h-100 shadow-sm cheatsheet-card">
                <div class="card-body">
                    <i class="fas fa-file-alt fa-3x text-primary mb-3"></i>
                    <h5>Public Cheatsheet</h5>
                    <p>View all scales in one printable page</p>
                    <a href="cheatsheet-public.jsp" class="btn btn-primary">View →</a>
                </div>
            </div>
        </div>
        <div class="col-md-4">
		    <div class="card text-center h-100 shadow-sm cheatsheet-card">
		        <div class="card-body">
		            <i class="fas fa-guitar fa-3x text-success mb-3"></i>
		            <h5>🎸 Learn Scales</h5>
		            <p>Step-by-step lessons for beginners</p>
		            <a href="register" class="btn btn-success">Start Learning →</a>
		            
		        </div>
		    </div>
		</div>
        <div class="col-md-4">
            <div class="card text-center h-100 shadow-sm cheatsheet-card">
                <div class="card-body">
                    <i class="fas fa-plus-circle fa-3x text-info mb-3"></i>
                    <h5>Create Cheatsheet</h5>
                    <p>Build your custom reference</p>
                    <a href="login" class="btn btn-info">Create →</a>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- What You'll Learn - Dynamic Topics Section -->
<h3 class="section-title">
    <i class="fas fa-book-open" style="margin-right: 10px;"></i> What You'll Learn
</h3>
<div class="container">
    <div class="row">
        <c:choose>
            <c:when test="${empty latestTopics}">
                <div class="col-12 text-center">
                    <div class="alert alert-info">
                        <i class="fas fa-info-circle"></i> Topics coming soon! Check back later.
                    </div>
                </div>
            </c:when>
            <c:otherwise>
                <c:forEach var="topic" items="${latestTopics}" varStatus="loop">
                    <div class="col-md-4 mb-4">
                        <div class="topic-card" onclick="location.href='register'">
                            <div class="card-header-gradient">
                                <c:choose>
                                    <c:when test="${fn:contains(topic.title, 'Alternate')}">
                                        <i class="fas fa-hand-peace"></i>
                                    </c:when>
                                    <c:when test="${fn:contains(topic.title, 'Blue')}">
                                        <i class="fas fa-music"></i>
                                    </c:when>
                                    <c:when test="${fn:contains(topic.title, 'Chord')}">
                                        <i class="fas fa-chart-bar"></i>
                                    </c:when>
                                    <c:when test="${fn:contains(topic.title, 'Pentatonic')}">
                                        <i class="fas fa-star"></i>
                                    </c:when>
                                    <c:when test="${fn:contains(topic.title, 'Minor')}">
                                        <i class="fas fa-moon"></i>
                                    </c:when>
                                    <c:when test="${fn:contains(topic.title, 'Major')}">
                                        <i class="fas fa-sun"></i>
                                    </c:when>
                                    <c:otherwise>
                                        <i class="fas fa-guitar"></i>
                                    </c:otherwise>
                                </c:choose>
                                <c:if test="${loop.index < 3}">
                                    <span class="badge-new">NEW</span>
                                </c:if>
                            </div>
                            <div class="card-content">
                                <h3>${topic.title}</h3>
                                <p>${not empty topic.description ? fn:substring(topic.description, 0, 90) : 'Learn this scale with detailed diagrams and tabs'}${fn:length(topic.description) > 90 ? '...' : ''}</p>
                                <a href="register" class="start-link">
                                    Start Learning <i class="fas fa-arrow-right"></i>
                                </a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<!-- Scale Preview Section - Dynamic from Items -->
<h3 class="section-title">
    <i class="fas fa-chart-line" style="margin-right: 10px;"></i> Scale Previews
</h3>
<div class="container">
    <div class="row">
        <c:choose>
            <c:when test="${empty previewItems}">
                <div class="col-12 text-center">
                    <div class="alert alert-info">
                        <i class="fas fa-info-circle"></i> Scale examples coming soon!
                    </div>
                </div>
            </c:when>
            <c:otherwise>
                <c:forEach var="item" items="${previewItems}">
                    <div class="col-md-6">
                        <div class="scale-preview">
                            <h5><i class="fas fa-music" style="color: #667eea;"></i> ${item.name}</h5>
                            <c:choose>
                                <c:when test="${not empty item.tabSnippet}">
                                    <div class="tab-preview">${fn:substring(item.tabSnippet, 0, 120)}${fn:length(item.tabSnippet) > 120 ? '...' : ''}</div>
                                </c:when>
                                <c:otherwise>
                                    <div class="tab-preview">Tab snippet coming soon...</div>
                                </c:otherwise>
                            </c:choose>
                            <c:if test="${not empty item.notes}">
                                <small class="text-muted d-block mt-2">💡 ${fn:substring(item.notes, 0, 80)}${fn:length(item.notes) > 80 ? '...' : ''}</small>
                            </c:if>
                        </div>
                    </div>
                </c:forEach>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<!-- Why Choose Us - Statistics from Database -->
<h3 class="section-title">
    <i class="fas fa-chart-line" style="margin-right: 10px;"></i> Why Choose Us?
</h3>
<div class="container">
    <div class="row text-center">
    <div class="col-md-3 col-6">
	    <div class="feature-box">
	        <div class="feature-icon">
	            <i class="fas fa-music"></i>
	        </div>
	        <div class="stat-number">50+</div>
	        <p class="mb-0">Practice Songs</p>
	    </div>
	</div>
    <div class="col-md-3 col-6">
        <div class="feature-box">
            <div class="feature-icon">
                <i class="fas fa-guitar"></i>
            </div>
            <div class="stat-number">${totalItems}</div>
            <p class="mb-0">Tab Examples</p>
        </div>
    </div>
    <div class="col-md-3 col-6">
        <div class="feature-box">
            <div class="feature-icon">
                <i class="fas fa-smile"></i>
            </div>
            <div class="stat-number">100%</div>
            <p class="mb-0">Beginner Friendly</p>
        </div>
    </div>
    <div class="col-md-3 col-6">
        <div class="feature-box">
            <div class="feature-icon">
                <i class="fas fa-clock"></i>
            </div>
            <div class="stat-number">24/7</div>
            <p class="mb-0">Access Anytime</p>
        </div>
    </div>
</div>
</div>

<!-- Testimonials Section -->
<h3 class="section-title">
    <i class="fas fa-star" style="margin-right: 10px;"></i> What Guitarists Say
</h3>
<div class="container">
    <div class="row">
        <div class="col-md-4">
            <div class="testimonial">
                <div class="testimonial-avatar">
                    <i class="fas fa-user"></i>
                </div>
                <div>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                </div>
                <p class="mt-3">"Finally, scales make sense! The diagrams are so clear and easy to understand."</p>
                <strong>- Mike R.</strong>
                <div><small>Beginner Guitarist</small></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="testimonial">
                <div class="testimonial-avatar">
                    <i class="fas fa-user"></i>
                </div>
                <div>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                </div>
                <p class="mt-3">"Best resource for learning scales. The tab snippets helped me improve my speed."</p>
                <strong>- Sarah K.</strong>
                <div><small>Intermediate Player</small></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="testimonial">
                <div class="testimonial-avatar">
                    <i class="fas fa-user"></i>
                </div>
                <div>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star-half-alt"></i>
                </div>
                <p class="mt-3">"I've tried many apps, but this one is perfect for beginners. Highly recommended!"</p>
                <strong>- David L.</strong>
                <div><small>Self-taught Guitarist</small></div>
            </div>
        </div>
    </div>
</div>

<!-- Call to Action -->
<div class="container text-center mt-5 mb-5">
    <div class="p-5" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border-radius: 30px;">
        <h3 style="color: white; font-weight: 800;">Ready to Start Your Guitar Journey?</h3>
        <p class="text-white-50 mt-2">Join ${totalTopics > 0 ? totalTopics : 'thousands of'} guitarists learning scales the easy way</p>
        <a href="register" class="btn btn-custom mt-3">
            <i class="fas fa-rocket"></i> Create Free Account
        </a>
        <p class="text-white-50 mt-3 small">No credit card required • Free forever</p>
    </div>
</div>

<!-- Footer -->
<footer>
    <div class="container text-center">
        <p class="mb-2">🎸 “Practice scales daily, master songs forever.” 🎶</p>
        <div class="mt-3">
            <a href="#" class="text-white me-3"><i class="fab fa-twitter fa-lg"></i></a>
            <a href="#" class="text-white me-3"><i class="fab fa-instagram fa-lg"></i></a>
            <a href="#" class="text-white me-3"><i class="fab fa-facebook fa-lg"></i></a>
            <a href="#" class="text-white"><i class="fab fa-youtube fa-lg"></i></a>
        </div>
        <small class="d-block mt-3">&copy; 2026 Guitar Scales Cheatsheet Project | All rights reserved</small>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Animate cards on scroll
    const observerOptions = {
        threshold: 0.2
    };
    
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.style.opacity = '1';
                entry.target.style.transform = 'translateY(0)';
            }
        });
    }, observerOptions);
    
    document.querySelectorAll('.topic-card, .feature-box, .testimonial, .scale-preview').forEach(el => {
        el.style.opacity = '0';
        el.style.transform = 'translateY(30px)';
        el.style.transition = 'all 0.6s ease';
        observer.observe(el);
    });
</script>
</body>
</html>