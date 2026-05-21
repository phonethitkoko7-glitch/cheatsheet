<%-- /WEB-INF/view/dashboard.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - Guitar Scales</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * {
            font-family: 'Inter', sans-serif;
        }
        
        body {
            background-color: #f5f7fb;
            margin: 0;
            padding: 0;
        }
        
        /* Sidebar Styles */
        .sidebar {
            position: fixed;
            left: 0;
            top: 0;
            height: 100vh;
            width: 280px;
            background: linear-gradient(135deg, #1a1c2e 0%, #2d3a4a 100%);
            color: white;
            transition: all 0.3s ease;
            z-index: 1000;
            box-shadow: 2px 0 10px rgba(0,0,0,0.1);
        }
        
        .sidebar-header {
            padding: 25px 20px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }
        
        .sidebar-header h3 {
            margin: 0;
            font-size: 1.5rem;
            font-weight: 700;
        }
        
        .sidebar-header p {
            margin: 5px 0 0;
            font-size: 0.8rem;
            opacity: 0.7;
        }
        
        .sidebar-menu {
            padding: 20px 0;
        }
        
        .menu-item {
            padding: 12px 25px;
            margin: 5px 15px;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        
        .menu-item:hover {
            background: rgba(255,255,255,0.1);
            transform: translateX(5px);
        }
        
        .menu-item.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            box-shadow: 0 5px 15px rgba(102,126,234,0.3);
        }
        
        .menu-item i {
            width: 24px;
            font-size: 1.2rem;
        }
        
        /* Main Content */
        .main-content {
            margin-left: 280px;
            padding: 20px 30px;
        }
        
        /* Top Navbar */
        .top-navbar {
            background: white;
            border-radius: 15px;
            padding: 15px 25px;
            margin-bottom: 25px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }
        
        .page-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: #1a1c2e;
            margin: 0;
        }
        
        .search-form {
            flex: 1;
            max-width: 350px;
        }
        
        .search-form .input-group {
            border-radius: 50px;
            overflow: hidden;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
        }
        
        .search-form input {
            border: 1px solid #e2e8f0;
            padding: 10px 18px;
            font-size: 0.9rem;
        }
        
        .search-form button {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            padding: 0 20px;
            color: white;
        }
        
        .user-info {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .user-avatar {
            width: 45px;
            height: 45px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
            font-size: 1.2rem;
        }
        
        /* Stat Cards */
        .stat-card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 25px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
            border-left: 4px solid;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }
        
        .stat-card.blue { border-left-color: #667eea; }
        .stat-card.green { border-left-color: #48bb78; }
        .stat-card.orange { border-left-color: #ed8936; }
        .stat-card.purple { border-left-color: #9f7aea; }
        
        .stat-number {
            font-size: 2rem;
            font-weight: 800;
            color: #1a1c2e;
            margin: 10px 0;
        }
        
        .stat-label {
            color: #718096;
            font-size: 0.9rem;
            margin: 0;
        }
        
        /* Content Cards */
        .content-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            margin-bottom: 25px;
        }
        
        .card-header {
            background: white;
            padding: 20px 25px;
            border-bottom: 2px solid #f0f2f5;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
        }
        
        .card-header h4 {
            margin: 0;
            font-weight: 700;
            color: #1a1c2e;
        }
        
        .btn-add {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            color: white;
            font-weight: 500;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn-add:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102,126,234,0.3);
            color: white;
        }
        
        /* Tables */
        .data-table {
            width: 100%;
            padding: 0 25px 25px 25px;
        }
        
        .data-table table {
            width: 100%;
            border-collapse: collapse;
        }
        
        .data-table th {
            text-align: left;
            padding: 15px 10px;
            background-color: #f8f9fc;
            color: #4a5568;
            font-weight: 600;
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 2px solid #e2e8f0;
        }
        
        .data-table td {
            padding: 15px 10px;
            border-bottom: 1px solid #e2e8f0;
            color: #2d3748;
        }
        
        .data-table tr:hover {
            background-color: #f8f9fc;
        }
        
        .badge-type {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
        }
        
        .badge-theory { background: #e0f2fe; color: #0284c7; }
        .badge-practice { background: #dcfce7; color: #16a34a; }
        .badge-reference { background: #fef3c7; color: #d97706; }
        .badge-progression { background: #e9d8fd; color: #6b21a5; }
        
        .btn-edit {
            background: #fbbf24;
            border: none;
            padding: 6px 12px;
            border-radius: 6px;
            color: #78350f;
            font-size: 0.8rem;
            margin: 0 3px;
            transition: all 0.2s;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn-delete {
            background: #ef4444;
            border: none;
            padding: 6px 12px;
            border-radius: 6px;
            color: white;
            font-size: 0.8rem;
            margin: 0 3px;
            transition: all 0.2s;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn-edit:hover, .btn-delete:hover {
            transform: scale(1.05);
        }
        
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #a0aec0;
        }
        
        .empty-state i {
            font-size: 4rem;
            margin-bottom: 15px;
        }
        
        /* Alerts */
        .toast-alert {
            position: fixed;
            top: 20px;
            right: 20px;
            z-index: 9999;
            animation: slideIn 0.3s ease;
        }
        
        @keyframes slideIn {
            from {
                transform: translateX(100%);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
        }
        
        @media (max-width: 992px) {
            .sidebar {
                transform: translateX(-100%);
            }
            .main-content {
                margin-left: 0;
                padding: 15px;
            }
            .top-navbar {
                flex-direction: column;
                align-items: stretch;
            }
            .search-form {
                max-width: 100%;
            }
            .col-md-2 {
                width: 50%;
            }
        }
    </style>
</head>
<body>

<!-- Sidebar -->
<div class="sidebar">
    <div class="sidebar-header">
        <h3><i class="fas fa-guitar"></i> GuitarScales</h3>
        <p>Content Management System</p>
    </div>
    <div class="sidebar-menu">
        <div class="menu-item active" data-tab="overview">
            <i class="fas fa-tachometer-alt"></i>
            <span>Overview</span>
        </div>
        <div class="menu-item" data-tab="topics">
            <i class="fas fa-book"></i>
            <span>Topics</span>
        </div>
        <div class="menu-item" data-tab="sections">
            <i class="fas fa-layer-group"></i>
            <span>Sections</span>
        </div>
        <div class="menu-item" data-tab="items">
            <i class="fas fa-music"></i>
            <span>Items</span>
        </div>
        <div class="menu-item" data-tab="progressions">
            <i class="fas fa-chart-line"></i>
            <span>Progressions</span>
        </div>
        <div class="menu-item" data-tab="users">
            <i class="fas fa-users"></i>
            <span>Users</span>
        </div>
        <div class="menu-item" data-tab="analytics">
            <i class="fas fa-chart-pie"></i>
            <span>Analytics</span>
        </div>
    </div>
</div>

<!-- Main Content -->
<div class="main-content">
    
    <!-- Top Navbar with Search -->
    <div class="top-navbar">
        <h2 class="page-title" id="pageTitle">Dashboard Overview</h2>
        
        <!-- Search Bar -->
        <form class="search-form" action="${pageContext.request.contextPath}/search" method="get">
            <div class="input-group">
                <input type="text" class="form-control" name="q" placeholder="Search topics, sections, items, progressions..." aria-label="Search">
                <button class="btn" type="submit">
                    <i class="fas fa-search"></i>
                </button>
            </div>
        </form>
        
        <div class="user-info">
            <span><i class="fas fa-bell"></i></span>
            <div class="user-avatar">
                ${fn:substring(sessionScope.user.name, 0, 1)}
            </div>
            <div>
                <strong>${sessionScope.user.name}</strong><br>
                <small style="color: #718096;">Administrator</small>
            </div>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-danger btn-sm">
                <i class="fas fa-sign-out-alt"></i> Logout
            </a>
        </div>
    </div>
    
    <!-- Alert Messages -->
    <c:if test="${param.topicAdded != null || param.sectionAdded != null || param.itemAdded != null || param.progressionAdded != null}">
        <div class="toast-alert alert alert-success">
            <i class="fas fa-check-circle"></i> Content created successfully!
        </div>
    </c:if>
    <c:if test="${param.topicUpdated != null || param.sectionUpdated != null || param.itemUpdated != null || param.progressionUpdated != null}">
        <div class="toast-alert alert alert-info">
            <i class="fas fa-edit"></i> Content updated successfully!
        </div>
    </c:if>
    <c:if test="${param.topicDeleted != null || param.sectionDeleted != null || param.itemDeleted != null || param.progressionDeleted != null}">
        <div class="toast-alert alert alert-warning">
            <i class="fas fa-trash"></i> Content deleted successfully!
        </div>
    </c:if>
    
    <!-- Dashboard Overview -->
    <div id="overviewPanel">
        <!-- Stat Cards -->
        <div class="row">
            <div class="col-md-2 col-sm-6">
                <div class="stat-card blue">
                    <i class="fas fa-book fa-2x" style="color: #667eea;"></i>
                    <div class="stat-number">${fn:length(topics)}</div>
                    <p class="stat-label">Total Topics</p>
                </div>
            </div>
            <div class="col-md-2 col-sm-6">
                <div class="stat-card green">
                    <i class="fas fa-layer-group fa-2x" style="color: #48bb78;"></i>
                    <div class="stat-number">${fn:length(sections)}</div>
                    <p class="stat-label">Total Sections</p>
                </div>
            </div>
            <div class="col-md-2 col-sm-6">
                <div class="stat-card orange">
                    <i class="fas fa-music fa-2x" style="color: #ed8936;"></i>
                    <div class="stat-number">${fn:length(items)}</div>
                    <p class="stat-label">Total Items</p>
                </div>
            </div>
            <div class="col-md-2 col-sm-6">
                <div class="stat-card purple">
                    <i class="fas fa-chart-line fa-2x" style="color: #9f7aea;"></i>
                    <div class="stat-number">${fn:length(progressions)}</div>
                    <p class="stat-label">Progressions</p>
                </div>
            </div>
            <div class="col-md-2 col-sm-6">
                <div class="stat-card" style="border-left-color: #f59e0b;">
                    <i class="fas fa-users fa-2x" style="color: #f59e0b;"></i>
                    <div class="stat-number">${fn:length(users)}</div>
                    <p class="stat-label">Total Users</p>
                </div>
            </div>
        </div>
        
        <!-- Quick Actions -->
        <div class="content-card">
            <div class="card-header">
                <h4><i class="fas fa-bolt"></i> Quick Actions</h4>
            </div>
            <div class="data-table">
                <div class="row text-center">
                    <div class="col-md-3 col-sm-6 mb-3">
                        <a href="${pageContext.request.contextPath}/topic?action=add" class="btn btn-add w-100">
                            <i class="fas fa-plus"></i> Add Topic
                        </a>
                    </div>
                    <div class="col-md-3 col-sm-6 mb-3">
                        <a href="${pageContext.request.contextPath}/section?action=add" class="btn btn-add w-100">
                            <i class="fas fa-plus"></i> Add Section
                        </a>
                    </div>
                    <div class="col-md-3 col-sm-6 mb-3">
                        <a href="${pageContext.request.contextPath}/item?action=add" class="btn btn-add w-100">
                            <i class="fas fa-plus"></i> Add Item
                        </a>
                    </div>
                    <div class="col-md-3 col-sm-6 mb-3">
                        <a href="${pageContext.request.contextPath}/progression?action=add" class="btn btn-add w-100">
                            <i class="fas fa-plus"></i> Add Progression
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- TOPICS TAB -->
    <div id="topicsPanel" style="display: none;">
        <div class="content-card">
            <div class="card-header">
                <h4><i class="fas fa-book"></i> Manage Topics</h4>
                <a href="${pageContext.request.contextPath}/topic?action=add" class="btn btn-add">
                    <i class="fas fa-plus"></i> Create New Topic
                </a>
            </div>
            <div class="data-table">
                <c:choose>
                    <c:when test="${empty topics}">
                        <div class="empty-state">
                            <i class="fas fa-folder-open"></i>
                            <p>No topics yet. Click "Create New Topic" to get started!</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Title</th>
                                    <th>Description</th>
                                    <th>Created By</th>
                                    <th class="text-center">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="topic" items="${topics}">
                                    <tr>
                                        <td style="vertical-align: middle;">${topic.topicId}</td>
                                        <td style="vertical-align: middle;"><strong>${topic.title}</strong></td>
                                        <td style="vertical-align: middle;">${topic.description}</td>
                                        <td style="vertical-align: middle;">${topic.userName}</td>
                                        <td class="text-center" style="vertical-align: middle; white-space: nowrap;">
                                            <a href="${pageContext.request.contextPath}/topic?action=edit&topicId=${topic.topicId}" class="btn btn-sm btn-warning" style="margin-right: 5px; border-radius: 6px;">
                                                <i class="fas fa-edit"></i> Edit
                                            </a>
                                            <a href="${pageContext.request.contextPath}/topic?action=delete&topicId=${topic.topicId}" 
                                               class="btn btn-sm btn-danger" 
                                               onclick="return confirm('Delete this topic? All sections and items will be lost!')"
                                               style="border-radius: 6px;">
                                                <i class="fas fa-trash"></i> Delete
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
    
    <!-- SECTIONS TAB -->
    <div id="sectionsPanel" style="display: none;">
        <div class="content-card">
            <div class="card-header">
                <h4><i class="fas fa-layer-group"></i> Manage Sections</h4>
                <a href="${pageContext.request.contextPath}/section?action=add" class="btn btn-add">
                    <i class="fas fa-plus"></i> Create New Section
                </a>
            </div>
            <div class="data-table">
                <c:choose>
                    <c:when test="${empty sections}">
                        <div class="empty-state">
                            <i class="fas fa-layer-group"></i>
                            <p>No sections yet. Create a section under a topic!</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Title</th>
                                    <th>Type</th>
                                    <th>Topic</th>
                                    <th class="text-center">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="section" items="${sections}">
                                    <tr>
                                        <td style="vertical-align: middle;">${section.sectionId}</td>
                                        <td style="vertical-align: middle;"><strong>${section.title}</strong></td>
                                        <td style="vertical-align: middle;">
                                            <span class="badge-type badge-${section.contentType}">${section.contentType}</span>
                                        </td>
                                        <td style="vertical-align: middle;">${section.topicTitle}</td>
                                        <td class="text-center" style="vertical-align: middle; white-space: nowrap;">
                                            <a href="${pageContext.request.contextPath}/section?action=edit&sectionId=${section.sectionId}" class="btn btn-sm btn-warning" style="margin-right: 5px; border-radius: 6px;">
                                                <i class="fas fa-edit"></i> Edit
                                            </a>
                                            <a href="${pageContext.request.contextPath}/section?action=delete&sectionId=${section.sectionId}" 
                                               class="btn btn-sm btn-danger" 
                                               onclick="return confirm('Delete this section? All items in it will be lost!')"
                                               style="border-radius: 6px;">
                                                <i class="fas fa-trash"></i> Delete
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
    
    <!-- ITEMS TAB -->
<div id="itemsPanel" style="display: none;">
    <div class="content-card">
        <div class="card-header">
            <h4><i class="fas fa-music"></i> Manage Items</h4>
            <a href="${pageContext.request.contextPath}/item?action=add" class="btn btn-add">
                <i class="fas fa-plus"></i> Create New Item
            </a>
        </div>
        <div class="data-table">
            <c:choose>
                <c:when test="${empty items}">
                    <div class="empty-state">
                        <i class="fas fa-music"></i>
                        <p>No items yet. Add learning materials to sections!</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Section</th>
                                <th class="text-center">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="item" items="${items}">
                                <tr>
                                    <td style="vertical-align: middle;">${item.itemId}</td>
                                    <td style="vertical-align: middle;"><strong>${item.name}</strong></td>
                                    <td style="vertical-align: middle;">${item.sectionTitle}</td>
                                    <td class="text-center" style="vertical-align: middle; white-space: nowrap;">
                                        <a href="${pageContext.request.contextPath}/item?action=edit&itemId=${item.itemId}" class="btn btn-sm btn-warning" style="margin-right: 5px; border-radius: 6px;">
                                            <i class="fas fa-edit"></i> Edit
                                        </a>
                                        <a href="${pageContext.request.contextPath}/item?action=delete&itemId=${item.itemId}" 
                                           class="btn btn-sm btn-danger" 
                                           onclick="return confirm('Delete this item?')"
                                           style="border-radius: 6px;">
                                            <i class="fas fa-trash"></i> Delete
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>
    
    <!-- PROGRESSIONS TAB -->
    <div id="progressionsPanel" style="display: none;">
        <div class="content-card">
            <div class="card-header">
                <h4><i class="fas fa-chart-line"></i> Manage Chord Progressions</h4>
                <a href="${pageContext.request.contextPath}/progression?action=add" class="btn btn-add">
                    <i class="fas fa-plus"></i> Create New Progression
                </a>
            </div>
            <div class="data-table">
                <c:choose>
                    <c:when test="${empty progressions}">
                        <div class="empty-state">
                            <i class="fas fa-chart-line"></i>
                            <p>No chord progressions yet. Add popular progressions to sections!</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Formula</th>
                                    <th>Key</th>
                                    <th>Example Song</th>
                                    <th>Section</th>
                                    <th class="text-center">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="prog" items="${progressions}">
                                    <tr>
                                        <td style="vertical-align: middle;">${prog.progressionId}</td>
                                        <td style="vertical-align: middle;"><strong><code>${prog.formula}</code></strong></td>
                                        <td style="vertical-align: middle;">${prog.exampleKey}</td>
                                        <td style="vertical-align: middle;">${prog.exampleSong}</td>
                                        <td style="vertical-align: middle;">${prog.sectionTitle}</td>
                                        <td class="text-center" style="vertical-align: middle; white-space: nowrap;">
                                            <a href="${pageContext.request.contextPath}/progression?action=edit&progressionId=${prog.progressionId}" class="btn btn-sm btn-warning" style="margin-right: 5px; border-radius: 6px;">
                                                <i class="fas fa-edit"></i> Edit
                                            </a>
                                            <a href="${pageContext.request.contextPath}/progression?action=delete&progressionId=${prog.progressionId}" 
                                               class="btn btn-sm btn-danger" 
                                               onclick="return confirm('Delete this chord progression?')"
                                               style="border-radius: 6px;">
                                                <i class="fas fa-trash"></i> Delete
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
    
    <!-- USERS TAB -->
    <div id="usersPanel" style="display: none;">
        <div class="content-card">
            <div class="card-header">
                <h4><i class="fas fa-users"></i> User Management</h4>
                <button class="btn btn-add" onclick="location.reload();">
                    <i class="fas fa-sync-alt"></i> Refresh
                </button>
            </div>
            <div class="data-table">
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead class="table-dark">
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Role</th>
                                <th class="text-center">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="user" items="${users}">
                                <tr>
                                    <td style="vertical-align: middle;">${user.userId}</td>
                                    <td style="vertical-align: middle;"><strong>${user.name}</strong></td>
                                    <td style="vertical-align: middle;">${user.email}</td>
                                    <td style="vertical-align: middle;">
                                        <c:choose>
                                            <c:when test="${user.role == 'admin'}">
                                                <span class="badge bg-danger"><i class="fas fa-crown"></i> Admin</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-primary"><i class="fas fa-user"></i> Learner</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-center" style="vertical-align: middle; white-space: nowrap;">
                                        <form action="${pageContext.request.contextPath}/admin/users" method="post" style="display: inline-block; margin-right: 5px;">
                                            <input type="hidden" name="action" value="changeRole">
                                            <input type="hidden" name="userId" value="${user.userId}">
                                            <select name="role" class="form-select form-select-sm d-inline-block" style="width: auto; display: inline-block; border-radius: 6px;">
                                                <option value="learner" ${user.role == 'learner' ? 'selected' : ''}>Learner</option>
                                                <option value="admin" ${user.role == 'admin' ? 'selected' : ''}>Admin</option>
                                            </select>
                                            <button type="submit" class="btn btn-sm btn-warning" style="border-radius: 6px; margin-left: 5px;">
                                                <i class="fas fa-save"></i> Save
                                            </button>
                                        </form>
                                        
                                        <c:if test="${user.userId != sessionScope.user.userId}">
                                            <a href="${pageContext.request.contextPath}/admin/users?action=delete&userId=${user.userId}" 
                                               class="btn btn-sm btn-danger" 
                                               onclick="return confirm('Delete user ${user.name}? This cannot be undone.')"
                                               style="border-radius: 6px;">
                                                <i class="fas fa-trash"></i> Delete
                                            </a>
                                        </c:if>
                                        <c:if test="${user.userId == sessionScope.user.userId}">
                                            <span class="text-muted small">(You)</span>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
                
                <c:if test="${empty users}">
                    <div class="text-center text-muted py-4">
                        <i class="fas fa-users fa-3x mb-2"></i>
                        <p>No users found.</p>
                    </div>
                </c:if>
            </div>
        </div>
    </div>
    
    <!-- ANALYTICS TAB -->
    <div id="analyticsPanel" style="display: none;">
        <div class="content-card">
            <div class="card-header">
                <h4><i class="fas fa-chart-pie"></i> Content Analytics</h4>
            </div>
            <div class="data-table">
                <h5>Content Distribution</h5>
                <ul class="list-group mb-4">
                    <li class="list-group-item d-flex justify-content-between align-items-center">
                        Topics
                        <span class="badge bg-primary rounded-pill">${fn:length(topics)}</span>
                    </li>
                    <li class="list-group-item d-flex justify-content-between align-items-center">
                        Sections
                        <span class="badge bg-success rounded-pill">${fn:length(sections)}</span>
                    </li>
                    <li class="list-group-item d-flex justify-content-between align-items-center">
                        Items
                        <span class="badge bg-info rounded-pill">${fn:length(items)}</span>
                    </li>
                    <li class="list-group-item d-flex justify-content-between align-items-center">
                        Progressions
                        <span class="badge bg-secondary rounded-pill">${fn:length(progressions)}</span>
                    </li>
                </ul>
                
                <h5>Recent Activity</h5>
                <ul class="list-group">
                    <li class="list-group-item">
                        <i class="fas fa-plus-circle text-success"></i> Total content items: ${fn:length(topics) + fn:length(sections) + fn:length(items) + fn:length(progressions)}
                    </li>
                    <li class="list-group-item">
                        <i class="fas fa-chart-simple"></i> Average items per section: 
                        <c:choose>
                            <c:when test="${fn:length(sections) > 0}">
                                ${fn:length(items) / fn:length(sections)}
                            </c:when>
                            <c:otherwise>0</c:otherwise>
                        </c:choose>
                    </li>
                </ul>
            </div>
        </div>
    </div>
    
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Tab switching
    const menuItems = document.querySelectorAll('.menu-item');
    const overviewPanel = document.getElementById('overviewPanel');
    const topicsPanel = document.getElementById('topicsPanel');
    const sectionsPanel = document.getElementById('sectionsPanel');
    const itemsPanel = document.getElementById('itemsPanel');
    const progressionsPanel = document.getElementById('progressionsPanel');
    const usersPanel = document.getElementById('usersPanel');
    const analyticsPanel = document.getElementById('analyticsPanel');
    const pageTitle = document.getElementById('pageTitle');
    
    // Initially show overview panel
    overviewPanel.style.display = 'block';
    topicsPanel.style.display = 'none';
    sectionsPanel.style.display = 'none';
    itemsPanel.style.display = 'none';
    if (progressionsPanel) progressionsPanel.style.display = 'none';
    if (usersPanel) usersPanel.style.display = 'none';
    analyticsPanel.style.display = 'none';
    
    menuItems.forEach(item => {
        item.addEventListener('click', function() {
            menuItems.forEach(mi => mi.classList.remove('active'));
            this.classList.add('active');
            
            const tab = this.getAttribute('data-tab');
            
            overviewPanel.style.display = 'none';
            topicsPanel.style.display = 'none';
            sectionsPanel.style.display = 'none';
            itemsPanel.style.display = 'none';
            if (progressionsPanel) progressionsPanel.style.display = 'none';
            if (usersPanel) usersPanel.style.display = 'none';
            analyticsPanel.style.display = 'none';
            
            if (tab === 'topics') {
                topicsPanel.style.display = 'block';
                pageTitle.textContent = 'Manage Topics';
            } else if (tab === 'sections') {
                sectionsPanel.style.display = 'block';
                pageTitle.textContent = 'Manage Sections';
            } else if (tab === 'items') {
                itemsPanel.style.display = 'block';
                pageTitle.textContent = 'Manage Items';
            } else if (tab === 'progressions') {
                if (progressionsPanel) progressionsPanel.style.display = 'block';
                pageTitle.textContent = 'Manage Chord Progressions';
            } else if (tab === 'users') {
                if (usersPanel) usersPanel.style.display = 'block';
                pageTitle.textContent = 'User Management';
            } else if (tab === 'analytics') {
                analyticsPanel.style.display = 'block';
                pageTitle.textContent = 'Analytics Dashboard';
            } else {
                overviewPanel.style.display = 'block';
                pageTitle.textContent = 'Dashboard Overview';
            }
        });
    });
    
    // Auto-hide alerts after 3 seconds
    setTimeout(function() {
        const alerts = document.querySelectorAll('.toast-alert');
        alerts.forEach(alert => {
            setTimeout(() => {
                alert.style.opacity = '0';
                setTimeout(() => alert.remove(), 300);
            }, 3000);
        });
    }, 1000);
</script>
</body>
</html>