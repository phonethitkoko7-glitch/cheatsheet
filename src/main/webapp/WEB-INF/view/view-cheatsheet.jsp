<%-- /WEB-INF/view/view-cheatsheet.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${cheatsheet.title} - Guitar Scales Cheatsheet</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @media print {
            .no-print { display: none !important; }
            .scale-item { break-inside: avoid; page-break-inside: avoid; }
            body { background: white; font-size: 11pt; }
        }
        
        body { background: #f5f7fb; }
        .cheatsheet-header {
            background: linear-gradient(135deg, #1a1c2e 0%, #2d3a4a 100%);
            color: white;
            padding: 40px 0;
            margin-bottom: 30px;
        }
        .scale-item {
            background: white;
            border-radius: 16px;
            padding: 20px;
            margin-bottom: 20px;
            border-left: 4px solid #667eea;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }
        .diagram-img {
            max-width: 100%;
            border-radius: 8px;
            margin: 10px 0;
            border: 1px solid #e0e0e0;
        }
        .tab-snippet {
            background: #1a1c2e;
            color: #68d391;
            padding: 12px;
            border-radius: 8px;
            font-family: 'Courier New', monospace;
            font-size: 0.7rem;
            overflow-x: auto;
            white-space: pre;
            margin: 10px 0;
        }
        .notes-box {
            background: #fef3c7;
            padding: 10px;
            border-radius: 8px;
            font-size: 0.75rem;
            color: #92400e;
            margin-top: 10px;
        }
        .formula-card {
            background: white;
            border-radius: 12px;
            padding: 12px;
            text-align: center;
            margin-bottom: 15px;
            border: 1px solid #e0e0e0;
        }
    </style>
</head>
<body>

<!-- Header -->
<div class="cheatsheet-header">
    <div class="container">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <h1><i class="fas fa-file-alt"></i> ${cheatsheet.title}</h1>
                <p class="mb-0">Created by ${cheatsheet.userName} • ${cheatsheet.createdAt}</p>
                <p class="small mt-1">${cheatsheet.description}</p>
            </div>
            <div class="no-print">
                <button class="btn btn-light" onclick="window.print()">
                    <i class="fas fa-print"></i> Print
                </button>
                <a href="my-cheatsheets" class="btn btn-outline-light ms-2">
                    <i class="fas fa-arrow-left"></i> Back
                </a>
            </div>
        </div>
    </div>
</div>

<div class="container">
    
    <!-- Quick Formulas -->
    <div class="row mb-4">
        <div class="col-12">
            <h4><i class="fas fa-bolt text-warning"></i> Quick Reference Formulas</h4>
        </div>
        <div class="col-md-3 col-6">
            <div class="formula-card">
                <strong>Major Scale</strong><br>
                <code>W-W-H-W-W-W-H</code>
            </div>
        </div>
        <div class="col-md-3 col-6">
            <div class="formula-card">
                <strong>Minor Scale</strong><br>
                <code>W-H-W-W-H-W-W</code>
            </div>
        </div>
        <div class="col-md-3 col-6">
            <div class="formula-card">
                <strong>Pentatonic</strong><br>
                <code>1-2-3-5-6</code>
            </div>
        </div>
        <div class="col-md-3 col-6">
            <div class="formula-card">
                <strong>Blues Scale</strong><br>
                <code>1-b3-4-b5-5-b7</code>
            </div>
        </div>
    </div>
    
    <!-- Scales in this Cheatsheet -->
    <h3><i class="fas fa-music"></i> Scales in this Cheatsheet</h3>
    
    <c:choose>
        <c:when test="${empty cheatsheet.items}">
            <div class="alert alert-info text-center">
                <i class="fas fa-info-circle"></i> No scales added to this cheatsheet yet.
            </div>
        </c:when>
        <c:otherwise>
            <c:forEach var="item" items="${cheatsheet.items}">
                <div class="scale-item">
                    <h5><i class="fas fa-guitar text-primary"></i> ${item.name}</h5>
                    <p class="text-muted small">${item.sectionTitle}</p>
                    
                    <c:if test="${not empty item.tabSnippet}">
                        <div class="tab-snippet">
                            ${item.tabSnippet}
                        </div>
                    </c:if>
                    
                    <c:if test="${not empty item.notes}">
                        <div class="notes-box">
                            <i class="fas fa-lightbulb"></i> <strong>Practice Tip:</strong> ${item.notes}
                        </div>
                    </c:if>
                </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>
    
    <div class="text-center mt-4 no-print">
        <button class="btn btn-success btn-lg" onclick="window.print()">
            <i class="fas fa-print"></i> Print This Cheatsheet
        </button>
    </div>
    
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>