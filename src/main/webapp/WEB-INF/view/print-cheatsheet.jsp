<%-- /WEB-INF/view/print-cheatsheet.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${cheatsheet.title} - Printable Cheatsheet</title>
    <style>
        @media print {
            body { margin: 0; padding: 20px; }
            .page-break { page-break-before: always; }
            .diagram { page-break-inside: avoid; }
        }
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
        }
        .cheatsheet-title {
            text-align: center;
            font-size: 24pt;
            margin-bottom: 10px;
        }
        .cheatsheet-meta {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
        }
        .scale {
            margin-bottom: 25px;
            page-break-inside: avoid;
        }
        .scale-name {
            font-size: 14pt;
            font-weight: bold;
            background: #f0f0f0;
            padding: 5px;
            margin-bottom: 10px;
        }
        .diagram {
            margin: 10px 0;
            text-align: center;
        }
        .diagram img {
            max-width: 100%;
            border: 1px solid #ddd;
            border-radius: 8px;
        }
        .tab {
            font-family: monospace;
            font-size: 8pt;
            background: #f5f5f5;
            padding: 10px;
            white-space: pre;
            overflow-x: auto;
            border: 1px solid #ddd;
        }
        .notes {
            margin-top: 8px;
            font-size: 9pt;
            color: #555;
        }
        footer {
            text-align: center;
            margin-top: 40px;
            font-size: 8pt;
            color: #999;
        }
    </style>
</head>
<body>

<h1 class="cheatsheet-title">🎸 ${cheatsheet.title}</h1>
<div class="cheatsheet-meta">
    Created by ${cheatsheet.userName} | ${cheatsheet.createdAt}
    <p>${cheatsheet.description}</p>
</div>

<c:forEach var="item" items="${cheatsheet.items}">
    <div class="scale">
        <div class="scale-name">${item.name}</div>
        
        <!-- ✅ ADDED: Diagram display -->
        <c:if test="${not empty item.diagramPath}">
            <div class="diagram">
                <img src="${pageContext.request.contextPath}${item.diagramPath}" 
                     alt="${item.name} diagram">
            </div>
        </c:if>
        
        <c:if test="${not empty item.tabSnippet}">
            <div class="tab">${item.tabSnippet}</div>
        </c:if>
        
        <c:if test="${not empty item.notes}">
            <div class="notes">💡 ${item.notes}</div>
        </c:if>
    </div>
</c:forEach>

<footer>
    Guitar Scales Cheatsheet - Created with Guitar Scales Platform
</footer>

<script>window.print();</script>
</body>
</html>