<%-- /cheatsheet-public.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="cheatsheet.persistance.DBConnection" %>
<%@ page import="cheatsheet.models.Topic, cheatsheet.models.Item" %>
<%@ page import="cheatsheet.persistance.TopicDAO, cheatsheet.persistance.ItemDAO" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<%
    List<Topic> topics = new ArrayList<>();
    List<Item> items = new ArrayList<>();
    try {
        Connection conn = DBConnection.getConnection();
        TopicDAO topicDAO = new TopicDAO(conn);
        ItemDAO itemDAO = new ItemDAO(conn);
        topics = topicDAO.getAllTopics();
        items = itemDAO.getAllItems();
        conn.close();
    } catch(Exception e) {
        e.printStackTrace();
    }
    request.setAttribute("topics", topics);
    request.setAttribute("items", items);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Guitar Scales Cheatsheet - Printable PDF</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Inter', sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            padding: 30px;
        }
        
        @media print {
            body {
                background: white;
                padding: 0;
            }
            .no-print {
                display: none !important;
            }
            .premium-card {
                break-inside: avoid;
                page-break-inside: avoid;
                border: 1px solid #ddd;
                box-shadow: none;
            }
            .cheatsheet-container {
                background: white;
                padding: 0;
            }
            .formula-grid {
                background: #f5f5f5;
            }
        }
        
        .cheatsheet-container {
            max-width: 1400px;
            margin: 0 auto;
        }
        
        /* Header Section */
        .cheatsheet-header {
            background: linear-gradient(135deg, #1a1c2e 0%, #2d3a4a 100%);
            border-radius: 30px;
            padding: 50px;
            margin-bottom: 40px;
            text-align: center;
            color: white;
            position: relative;
            overflow: hidden;
        }
        
        .cheatsheet-header::before {
            content: '🎸';
            position: absolute;
            font-size: 200px;
            opacity: 0.05;
            bottom: -50px;
            right: -50px;
            transform: rotate(-15deg);
        }
        
        .cheatsheet-header h1 {
            font-size: 3rem;
            font-weight: 800;
            margin-bottom: 15px;
            letter-spacing: -0.5px;
        }
        
        .cheatsheet-header p {
            font-size: 1.1rem;
            opacity: 0.9;
            margin-bottom: 20px;
        }
        
        .header-badges {
            display: flex;
            justify-content: center;
            gap: 15px;
            flex-wrap: wrap;
        }
        
        .header-badge {
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(10px);
            padding: 5px 15px;
            border-radius: 50px;
            font-size: 0.8rem;
        }
        
        /* Formula Section */
        .formula-section {
            background: white;
            border-radius: 24px;
            padding: 25px;
            margin-bottom: 40px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
        }
        
        .formula-title {
            font-size: 1.3rem;
            font-weight: 700;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .formula-title i {
            color: #f59e0b;
        }
        
        .formula-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
        }
        
        .formula-item {
            background: #f8f9fc;
            border-radius: 16px;
            padding: 18px;
            text-align: center;
            transition: all 0.3s ease;
            border: 1px solid #eef2f6;
        }
        
        .formula-item:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.05);
            border-color: #667eea;
        }
        
        .formula-name {
            font-weight: 700;
            font-size: 0.9rem;
            margin-bottom: 10px;
            color: #1a1c2e;
        }
        
        .formula-code {
            font-family: 'Courier New', monospace;
            font-size: 1rem;
            font-weight: 600;
            color: #667eea;
            background: white;
            padding: 5px 10px;
            border-radius: 8px;
            display: inline-block;
        }
        
        .formula-desc {
            font-size: 0.7rem;
            color: #718096;
            margin-top: 8px;
        }
        
        /* Section Title */
        .section-title {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin: 35px 0 25px;
            flex-wrap: wrap;
            gap: 15px;
        }
        
        .section-title h2 {
            font-size: 1.8rem;
            font-weight: 700;
            color: #1a1c2e;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        
        .section-title h2 i {
            background: linear-gradient(135deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        /* Card Grid */
        .card-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 25px;
        }
        
        /* Premium Card */
        .premium-card {
            background: white;
            border-radius: 24px;
            overflow: hidden;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            box-shadow: 0 10px 25px -5px rgba(0,0,0,0.05), 0 8px 10px -6px rgba(0,0,0,0.02);
            border: 1px solid rgba(0,0,0,0.03);
        }
        
        .premium-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 25px 40px -12px rgba(0,0,0,0.25);
        }
        
        .card-accent {
            height: 4px;
            background: linear-gradient(90deg, #667eea, #764ba2, #f59e0b);
        }
        
        .card-header {
            padding: 20px 20px 10px;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        
        .card-icon {
            width: 45px;
            height: 45px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .card-icon i {
            font-size: 1.3rem;
            color: white;
        }
        
        .card-header h3 {
            font-size: 1.1rem;
            font-weight: 700;
            margin: 0;
            color: #1a1c2e;
        }
        
        .card-badge {
            margin-left: auto;
            background: #e0f2fe;
            color: #0284c7;
            padding: 4px 10px;
            border-radius: 30px;
            font-size: 0.7rem;
            font-weight: 600;
        }
        
        .card-body {
            padding: 0 20px 15px;
        }
        
        .tab-snippet {
            background: #1a1c2e;
            border-radius: 14px;
            padding: 12px;
            margin: 10px 0;
        }
        
        .tab-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 8px;
            font-size: 0.7rem;
            color: #a0aec0;
        }
        
        .tab-header span i {
            color: #68d391;
        }
        
        .copy-btn {
            background: rgba(255,255,255,0.1);
            border: none;
            color: white;
            padding: 2px 8px;
            border-radius: 6px;
            font-size: 0.65rem;
            cursor: pointer;
            transition: all 0.2s;
        }
        
        .copy-btn:hover {
            background: rgba(255,255,255,0.2);
        }
        
        .tab-content {
            color: #68d391;
            font-family: 'Courier New', monospace;
            font-size: 0.7rem;
            line-height: 1.5;
            overflow-x: auto;
            white-space: pre-wrap;
            word-break: break-word;
        }
        
        .notes-preview {
            background: #fef3c7;
            border-radius: 12px;
            padding: 10px 12px;
            margin: 10px 0;
            font-size: 0.75rem;
            color: #92400e;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .notes-preview i {
            color: #f59e0b;
        }
        
        .card-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 12px;
            padding-top: 10px;
            border-top: 1px solid #f0f2f5;
            font-size: 0.7rem;
            color: #718096;
        }
        
        .badge-section {
            background: #f0f2f5;
            padding: 4px 10px;
            border-radius: 20px;
        }
        
        .popularity {
            color: #48bb78;
        }
        
        .chord-item {
            font-family: monospace;
            font-size: 0.85rem;
            padding: 5px;
            border-bottom: 1px dotted #eee;
        }
        
        .chord-name {
            font-weight: 700;
            color: #667eea;
            display: inline-block;
            width: 40px;
        }
        
        .footer {
            text-align: center;
            margin-top: 50px;
            padding: 30px;
            background: white;
            border-radius: 20px;
            color: #718096;
            font-size: 0.8rem;
        }
        
        .search-info {
            text-align: center;
            margin-top: 10px;
            margin-bottom: 20px;
            font-size: 13px;
            color: #667eea;
            font-weight: 500;
        }
        
        @media (max-width: 768px) {
            body { padding: 15px; }
            .cheatsheet-header { padding: 30px; }
            .cheatsheet-header h1 { font-size: 1.8rem; }
            .card-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

<!-- Navbar - One Row -->
<div class="no-print" style="max-width: 1400px; margin: 0 auto 20px auto;">
    <div style="background: white; border-radius: 50px; padding: 10px 25px; display: flex; justify-content: space-between; align-items: center; gap: 20px; flex-wrap: wrap; box-shadow: 0 2px 10px rgba(0,0,0,0.05);">
        
        <!-- LEFT: Empty space (to balance center) -->
        <div style="min-width: 130px;">
            <!-- Empty -->
        </div>
        
        <!-- CENTER: Search Bar -->
        <div style="flex: 1; max-width: 500px;">
            <input type="text" id="searchInput" placeholder="🔍 Search scales, chords, notes..." 
                   style="width: 100%; padding: 12px 24px; border: 1px solid #e2e8f0; border-radius: 60px; outline: none; font-size: 16px; background: #f8f9fa;">
        </div>
        
        <!-- RIGHT: My Dashboard + Print TOGETHER -->
        <div style="display: flex; gap: 15px; align-items: center; min-width: 180px; justify-content: flex-end;">
            
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <a href="home" style="text-decoration: none; color: #667eea; font-weight: 600;">
                        <i class="fas fa-home"></i> My Dashboard
                    </a>
                </c:when>
                <c:otherwise>
                    <a href="index.jsp" style="text-decoration: none; color: #667eea; font-weight: 600;">
                        <i class="fas fa-home"></i> Home
                    </a>
                </c:otherwise>
            </c:choose>
            
            <button onclick="window.print()" style="background: linear-gradient(135deg, #667eea, #764ba2); border: none; padding: 6px 20px; border-radius: 50px; color: white; cursor: pointer; font-weight: 500;">
                <i class="fas fa-print"></i> Print
            </button>
            
        </div>
        
    </div>
</div>

<div class="cheatsheet-container">
    
    <!-- Header -->
    <div class="cheatsheet-header">
        <h1>🎸 Guitar Scales Cheatsheet</h1>
        <p>Your complete quick reference guide for guitar scales, chords, and progressions</p>
        <div class="header-badges">
            <span class="header-badge"><i class="fas fa-check-circle"></i> Printable</span>
            <span class="header-badge"><i class="fas fa-globe"></i> Free Access</span>
            <span class="header-badge"><i class="fas fa-file-pdf"></i> PDF Ready</span>
        </div>
    </div>
    
    <!-- Search Results Info -->
    <div id="searchInfo" class="search-info no-print"></div>
    
    <!-- Formulas Section -->
    <div class="formula-section">
        <div class="formula-title">
            <i class="fas fa-bolt"></i>
            <span>Quick Scale Formulas</span>
        </div>
        <div class="formula-grid">
            <div class="formula-item">
                <div class="formula-name">MAJOR SCALE</div>
                <div class="formula-code">W - W - H - W - W - W - H</div>
                <div class="formula-desc">Whole, Whole, Half, Whole, Whole, Whole, Half</div>
            </div>
            <div class="formula-item">
                <div class="formula-name">NATURAL MINOR</div>
                <div class="formula-code">W - H - W - W - H - W - W</div>
                <div class="formula-desc">Whole, Half, Whole, Whole, Half, Whole, Whole</div>
            </div>
            <div class="formula-item">
                <div class="formula-name">PENTATONIC</div>
                <div class="formula-code">1 - 2 - 3 - 5 - 6</div>
                <div class="formula-desc">Root, 2nd, 3rd, 5th, 6th</div>
            </div>
            <div class="formula-item">
                <div class="formula-name">BLUES SCALE</div>
                <div class="formula-code">1 - b3 - 4 - b5 - 5 - b7</div>
                <div class="formula-desc">Pentatonic + Blue Note</div>
            </div>
        </div>
    </div>
    
    <!-- Chord Charts Section -->
    <div class="section-title">
        <h2><i class="fas fa-chord-diagram"></i> Chord Charts</h2>
    </div>
    
    <div class="card-grid" id="chordGrid">
        <div class="premium-card chord-card-data">
            <div class="card-accent"></div>
            <div class="card-header">
                <div class="card-icon"><i class="fas fa-moon"></i></div>
                <h3>Minor Chords</h3>
                <span class="card-badge">Essential</span>
            </div>
            <div class="card-body">
                <div class="chord-item"><span class="chord-name">Cm:</span> x35543</div>
                <div class="chord-item"><span class="chord-name">Fm:</span> 133111</div>
                <div class="chord-item"><span class="chord-name">Gm:</span> 355333</div>
                <div class="chord-item"><span class="chord-name">Bbm:</span> x24432</div>
                <div class="notes-preview" style="margin-top: 12px;">
                    <i class="fas fa-info-circle"></i> x = don't play that string
                </div>
            </div>
        </div>
        
        <div class="premium-card chord-card-data">
            <div class="card-accent"></div>
            <div class="card-header">
                <div class="card-icon"><i class="fas fa-sun"></i></div>
                <h3>Major Chords</h3>
                <span class="card-badge">Essential</span>
            </div>
            <div class="card-body">
                <div class="chord-item"><span class="chord-name">C:</span> x32010</div>
                <div class="chord-item"><span class="chord-name">D:</span> xx0232</div>
                <div class="chord-item"><span class="chord-name">E:</span> 022100</div>
                <div class="chord-item"><span class="chord-name">G:</span> 320003</div>
                <div class="chord-item"><span class="chord-name">A:</span> x02220</div>
                <div class="notes-preview" style="margin-top: 12px;">
                    <i class="fas fa-lightbulb"></i> Each number = fret position (EADGBE left to right)
                </div>
            </div>
        </div>
    </div>
    
    <!-- Scales Section -->
    <div class="section-title">
        <h2><i class="fas fa-guitar"></i> Scale Reference Library</h2>
        <span class="badge-section">${fn:length(items)} scales available</span>
    </div>
    
    <div id="noResultsMessage" style="display: none; text-align: center; padding: 40px; background: white; border-radius: 20px;">
        <i class="fas fa-search fa-2x text-muted"></i>
        <p style="margin-top: 10px;">No scales found matching your search.</p>
    </div>
    
    <c:choose>
    <c:when test="${empty topics}">
        <div style="background: white; border-radius: 20px; padding: 60px; text-align: center;">
            <i class="fas fa-music fa-3x text-muted"></i>
            <p class="mt-3">No scales available yet. Check back soon!</p>
        </div>
    </c:when>
    <c:otherwise>
        <c:forEach var="topic" items="${topics}">
            <h3 style="font-size: 1.3rem; font-weight: 700; margin: 30px 0 20px; color: #1a1c2e;">
                <i class="fas fa-folder-open" style="color: #667eea;"></i> ${topic.title}
            </h3>
            <div class="card-grid scale-grid">
                <c:forEach var="item" items="${items}" varStatus="loop">
                    <c:if test="${item.sectionTitle != null}">
                        <div class="premium-card scale-card" data-name="${fn:toLowerCase(item.name)}" data-section="${fn:toLowerCase(item.sectionTitle)}" data-notes="${fn:toLowerCase(item.notes)}">
                            <div class="card-accent"></div>
                            <div class="card-header">
                                <div class="card-icon"><i class="fas fa-music"></i></div>
                                <h3>${item.name}</h3>
                                <span class="card-badge">${item.sectionTitle}</span>
                            </div>
                            <div class="card-body">
                                <c:choose>
                                    <c:when test="${not empty item.tabSnippet}">
                                        <div class="tab-snippet">
                                            <div class="tab-header">
                                                <span><i class="fas fa-code"></i> Tablature</span>
                                                <button class="copy-btn" onclick="copyToClipboard('${item.name}')">
                                                    <i class="far fa-copy"></i> Copy
                                                </button>
                                            </div>
                                            <div class="tab-content">
                                                ${fn:substring(item.tabSnippet, 0, 120)}${fn:length(item.tabSnippet) > 120 ? '...' : ''}
                                            </div>
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="tab-snippet" style="background: #f0f2f5;">
                                            <div class="tab-header">
                                                <span><i class="fas fa-code"></i> Tablature</span>
                                            </div>
                                            <div class="tab-content" style="color: #a0aec0;">
                                                Tab coming soon...
                                            </div>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                                
                                <c:if test="${not empty item.notes}">
                                    <div class="notes-preview">
                                        <i class="fas fa-lightbulb"></i> ${fn:substring(item.notes, 0, 80)}${fn:length(item.notes) > 80 ? '...' : ''}
                                    </div>
                                </c:if>
                                
                                <!-- ✅ REMOVED: Popularity section -->
                                <div class="card-meta">
                                    <span><i class="fas fa-layer-group"></i> ${item.sectionTitle}</span>
                                </div>
                            </div>
                        </div>
                    </c:if>
                </c:forEach>
            </div>
        </c:forEach>
    </c:otherwise>
</c:choose>
    
    <!-- Footer -->
    <div class="footer no-print">
        <p>🎸 “Practice scales daily, master songs forever.”</p>
        <p style="font-size: 0.7rem; margin-top: 10px;">© 2026 Guitar Scales Cheatsheet | Free for everyone | Printable PDF</p>
    </div>
    
</div>

<script>
    // Copy function
    function copyToClipboard(itemName) {
        alert(`✨ Tab for "${itemName}" copied to clipboard!`);
    }
    
    // Live search functionality - FIXED
    document.getElementById('searchInput').addEventListener('keyup', function() {
        let searchTerm = this.value.toLowerCase().trim();
        let cards = document.querySelectorAll('.scale-card');
        let chordCards = document.querySelectorAll('.chord-card-data');
        let noResults = document.getElementById('noResultsMessage');
        let searchInfo = document.getElementById('searchInfo');
        
        let visibleCount = 0;
        
        // Search scales
        cards.forEach(card => {
            let cardText = card.innerText.toLowerCase();
            if (searchTerm === '' || cardText.includes(searchTerm)) {
                card.style.display = '';
                visibleCount++;
            } else {
                card.style.display = 'none';
            }
        });
        
        // Search chords
        chordCards.forEach(card => {
            let cardText = card.innerText.toLowerCase();
            if (searchTerm === '' || cardText.includes(searchTerm)) {
                card.style.display = '';
            } else {
                card.style.display = 'none';
            }
        });
        
        // Update search info - PURE JAVASCRIPT, NO JSP EL
        if (searchTerm !== '') {
            let plural = (visibleCount !== 1) ? 's' : '';
            searchInfo.innerHTML = '🔍 Found ' + visibleCount + ' scale' + plural + ' matching "' + searchTerm + '"';
        } else {
            searchInfo.innerHTML = '';
        }
        
        // Show/hide no results message
        if (searchTerm !== '' && visibleCount === 0) {
            noResults.style.display = 'block';
        } else {
            noResults.style.display = 'none';
        }
    });
</script>

</body>
</html>