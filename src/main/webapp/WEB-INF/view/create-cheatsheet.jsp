<%-- /WEB-INF/view/create-cheatsheet.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Create Custom Cheatsheet - Guitar Scales</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background: #f0f2f5; }
        .scale-card {
            background: white;
            border-radius: 12px;
            padding: 15px;
            margin-bottom: 15px;
            transition: all 0.2s;
            border: 1px solid #e0e0e0;
        }
        .scale-card:hover { transform: translateY(-2px); box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
        .tab-preview {
            background: #1a1c2e;
            color: #68d391;
            padding: 8px;
            border-radius: 6px;
            font-family: monospace;
            font-size: 0.65rem;
            overflow-x: auto;
            white-space: pre;
            margin-top: 8px;
        }
        .public-card {
            background: white;
            border-radius: 10px;
            padding: 12px;
            margin-bottom: 10px;
            border-left: 3px solid #28a745;
        }
        .toast-success {
            position: fixed;
            bottom: 20px;
            right: 20px;
            background: #28a745;
            color: white;
            padding: 12px 20px;
            border-radius: 8px;
            z-index: 9999;
            animation: fadeInOut 2s ease;
        }
        @keyframes fadeInOut {
            0% { opacity: 0; transform: translateY(20px); }
            15% { opacity: 1; transform: translateY(0); }
            85% { opacity: 1; transform: translateY(0); }
            100% { opacity: 0; transform: translateY(-20px); }
        }
        .current-cheatsheet-badge {
            background: #28a745;
            color: white;
            padding: 8px 15px;
            border-radius: 30px;
            margin-bottom: 15px;
            display: inline-block;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="home">
            <i class="fas fa-guitar"></i> Guitar Scales Cheatsheet
        </a>
        <div>
            <a href="my-cheatsheets" class="btn btn-outline-light btn-sm me-2">
                <i class="fas fa-star"></i> My Cheatsheets
            </a>
            <a href="home" class="btn btn-outline-light btn-sm">
                <i class="fas fa-home"></i> Home
            </a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="row">
        
        <!-- LEFT COLUMN: Create Cheatsheet Form -->
        <div class="col-md-4">
            <div class="card shadow-sm">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0"><i class="fas fa-plus-circle"></i> Create New Cheatsheet</h5>
                </div>
                <div class="card-body">
                    <form action="create-cheatsheet" method="post" id="createForm">
                        <div class="mb-3">
                            <label class="form-label fw-bold">Cheatsheet Title</label>
                            <input type="text" name="title" class="form-control" required 
                                   placeholder="e.g., My Blues Collection" id="titleInput">
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Description</label>
                            <textarea name="description" class="form-control" rows="3" 
                                      placeholder="What scales are in this cheatsheet?" id="descInput"></textarea>
                        </div>
                        <div class="mb-3 form-check">
                            <input type="checkbox" name="isPublic" class="form-check-input" value="true" id="isPublicCheck">
                            <label class="form-check-label" for="isPublicCheck">
                                <i class="fas fa-globe"></i> Make this cheatsheet public (others can view)
                            </label>
                        </div>
                        <button type="submit" class="btn btn-primary w-100" id="createBtn">
                            <i class="fas fa-file-alt"></i> Create Cheatsheet
                        </button>
                    </form>
                </div>
            </div>
            
            
            <!-- Current Cheatsheet Status -->
<c:if test="${currentCheatsheetId > 0}">
    <div class="card mt-3 border-success">
        <div class="card-body">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <i class="fas fa-check-circle fa-2x text-success"></i>
                </div>
                <div class="flex-grow-1 ms-3">
                    <h6 class="mb-0">Current Cheatsheet: <strong>${cheatsheet.title}</strong></h6>
                    
                </div>
                <a href="view-cheatsheet?id=${currentCheatsheetId}" class="btn btn-sm btn-success">
                    <i class="fas fa-eye"></i> View
                </a>
            </div>
            
            <!-- Show scales already in this cheatsheet -->
            <c:if test="${not empty cheatsheet.items}">
			                <div class="mt-3 pt-2 border-top">
			                    <div class="d-flex justify-content-between align-items-center mb-2">
			                        <span><i class="fas fa-music text-primary"></i> <strong>${fn:length(cheatsheet.items)}</strong> scales in this cheatsheet</span>
			                        <a href="view-cheatsheet?id=${currentCheatsheetId}" class="btn btn-sm btn-outline-success">
			                            <i class="fas fa-print"></i> Print
			                        </a>
			                    </div>
			                    <div class="small">
			                        <c:forEach var="addedItem" items="${cheatsheet.items}" varStatus="loop" end="2">
			                            <div class="d-flex justify-content-between align-items-center py-1">
			                                <span><i class="fas fa-music"></i> ${addedItem.name}</span>
			                                <a href="my-cheatsheets?action=removeItem&cheatsheetId=${currentCheatsheetId}&itemId=${addedItem.itemId}" 
			                                   class="text-danger small"
			                                   onclick="return confirm('Remove "${addedItem.name}"?')">
			                                    Remove
			                                </a>
			                            </div>
			                        </c:forEach>
			                        <c:if test="${fn:length(cheatsheet.items) > 3}">
			                            <div class="text-center mt-1">
			                                <a href="view-cheatsheet?id=${currentCheatsheetId}" class="small">+ ${fn:length(cheatsheet.items) - 3} more scales</a>
			                            </div>
			                        </c:if>
			                    </div>
			                </div>
			            </c:if>
			        </div>
			    </div>
			</c:if>
            
            <!-- User's Cheatsheets Dropdown -->
            <c:if test="${not empty userCheatsheets}">
                <div class="card mt-3">
                    <div class="card-header bg-secondary text-white">
                        <h6 class="mb-0"><i class="fas fa-star"></i> My Cheatsheets</h6>
                    </div>
                    <div class="card-body p-2">
                        <select id="cheatsheetSelect" class="form-select form-select-sm">
                            <option value="0">-- Select a cheatsheet --</option>
                            <c:forEach var="cs" items="${userCheatsheets}">
                                <option value="${cs.cheatsheetId}" ${cs.cheatsheetId == currentCheatsheetId ? 'selected' : ''}>
                                    ${cs.title} ${cs.isPublic ? '(Public)' : '(Private)'}
                                </option>
                            </c:forEach>
                        </select>
                        <button class="btn btn-sm btn-primary w-100 mt-2" id="switchCheatsheetBtn">
                            <i class="fas fa-exchange-alt"></i> Switch to Selected
                        </button>
                    </div>
                </div>
            </c:if>
            
            <!-- Public Cheatsheets -->
            <div class="card shadow-sm mt-3">
                <div class="card-header bg-success text-white">
                    <h5 class="mb-0"><i class="fas fa-globe"></i> Community Cheatsheets</h5>
                </div>
                <div class="card-body" style="max-height: 300px; overflow-y: auto;">
                    <c:choose>
                        <c:when test="${empty publicCheatsheets}">
                            <p class="text-muted text-center">No public cheatsheets yet</p>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="cs" items="${publicCheatsheets}">
                                <div class="public-card">
                                    <a href="view-cheatsheet?id=${cs.cheatsheetId}" class="text-decoration-none">
                                        <strong><i class="fas fa-file-pdf"></i> ${cs.title}</strong>
                                    </a>
                                    <br><small class="text-muted">by ${cs.userName} • ${cs.createdAt}</small>
                                </div>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
        
        <!-- RIGHT COLUMN: Available Scales to Add -->
        <div class="col-md-8">
            <div class="card shadow-sm">
                <div class="card-header bg-info text-white">
                    <h5 class="mb-0"><i class="fas fa-music"></i> Available Scales to Add</h5>
                </div>
                <div class="card-body" style="max-height: 600px; overflow-y: auto;">
                    
                    <!-- Show warning if no cheatsheet selected -->
                    <c:if test="${currentCheatsheetId == 0}">
                        <div class="alert alert-warning text-center">
                            <i class="fas fa-exclamation-triangle"></i> 
                            <strong>No cheatsheet selected!</strong><br>
                            Please <strong>create a cheatsheet</strong> or <strong>select one</strong> from the dropdown above.
                        </div>
                    </c:if>
                    
                    <c:choose>
                        <c:when test="${empty items}">
                            <p class="text-muted text-center">No scales available yet.</p>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="item" items="${items}">
                                <div class="scale-card">
                                    <div class="d-flex justify-content-between align-items-start">
                                        <div class="flex-grow-1">
                                            <h6 class="mb-1"><i class="fas fa-music text-primary"></i> ${item.name}</h6>
                                            <small class="text-muted"><i class="fas fa-folder-open"></i> ${item.sectionTitle}</small>
                                            
                                            <c:if test="${not empty item.tabSnippet}">
                                                <div class="tab-preview mt-2">
                                                    ${fn:substring(item.tabSnippet, 0, 120)}${fn:length(item.tabSnippet) > 120 ? '...' : ''}
                                                </div>
                                            </c:if>
                                            
                                            <c:if test="${not empty item.notes}">
                                                <div class="mt-2">
                                                    <small class="text-warning"><i class="fas fa-lightbulb"></i> ${fn:substring(item.notes, 0, 80)}...</small>
                                                </div>
                                            </c:if>
                                        </div>
                                        <div class="ms-3">
                                            <button class="btn btn-sm btn-outline-success add-btn" 
                                                    data-itemid="${item.itemId}"
                                                    data-itemname="${item.name}"
                                                    ${currentCheatsheetId == 0 ? 'disabled' : ''}>
                                                <i class="fas fa-plus"></i> Add
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Get current cheatsheet ID from server
    let currentCheatsheetId = ${currentCheatsheetId};
    
    // Show toast message
    function showToast(message, isSuccess = true) {
        const toast = document.createElement('div');
        toast.className = 'toast-success';
        toast.style.background = isSuccess ? '#28a745' : '#dc3545';
        toast.innerHTML = '<i class="fas fa-' + (isSuccess ? 'check-circle' : 'exclamation-circle') + '"></i> ' + message;
        document.body.appendChild(toast);
        setTimeout(() => toast.remove(), 2000);
    }
    
    // Add to cheatsheet function
    async function addToCheatsheet(itemId, itemName) {
        if (!currentCheatsheetId || currentCheatsheetId === 0) {
            showToast('❌ Please create or select a cheatsheet first!', false);
            return;
        }
        
        try {
            const response = await fetch('add-to-cheatsheet', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: 'cheatsheetId=' + currentCheatsheetId + '&itemId=' + itemId
            });
            
            if (response.ok) {
                showToast('✅ "' + itemName + '" added to your cheatsheet!');
                // Change button to show added
                const btn = document.querySelector(`.add-btn[data-itemid="${itemId}"]`);
                if (btn) {
                    btn.innerHTML = '<i class="fas fa-check"></i> Added';
                    btn.classList.remove('btn-outline-success');
                    btn.classList.add('btn-success');
                    btn.disabled = true;
                }
            } else {
                showToast('❌ Failed to add scale', false);
            }
        } catch (error) {
            console.error('Error:', error);
            showToast('❌ Error adding scale', false);
        }
    }
    
    // Attach click handlers to all add buttons
    document.querySelectorAll('.add-btn').forEach(btn => {
        btn.addEventListener('click', function() {
            const itemId = this.getAttribute('data-itemid');
            const itemName = this.getAttribute('data-itemname');
            addToCheatsheet(itemId, itemName);
        });
    });
    
    // Switch cheatsheet
    document.getElementById('switchCheatsheetBtn')?.addEventListener('click', function() {
        const select = document.getElementById('cheatsheetSelect');
        const newId = select.value;
        if (newId && newId !== '0') {
            window.location.href = 'create-cheatsheet?cheatsheetId=' + newId;
        } else {
            showToast('❌ Please select a valid cheatsheet', false);
        }
    });
    
    // After form submission, show loading
    document.getElementById('createForm')?.addEventListener('submit', function() {
        const btn = document.getElementById('createBtn');
        btn.disabled = true;
        btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Creating...';
    });
    
    // Check URL for success parameter
    const urlParams = new URLSearchParams(window.location.search);
    if (urlParams.get('created') === '1') {
        showToast('✅ Cheatsheet created successfully! Now add some scales.');
    }
</script>
</body>
</html>