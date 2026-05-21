<%-- /WEB-INF/view/login.jsp --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login | Guitar Scales Cheatsheet</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * {
            font-family: 'Inter', sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            padding: 40px 0;
        }
        
        .login-card {
            background: white;
            border-radius: 24px;
            border: none;
            overflow: hidden;
            box-shadow: 0 25px 50px -12px rgba(0,0,0,0.25);
            transition: transform 0.3s ease;
        }
        
        .login-card:hover {
            transform: translateY(-5px);
        }
        
        .card-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 35px;
            text-align: center;
            border: none;
        }
        
        .card-header i {
            font-size: 3.5rem;
            color: white;
            margin-bottom: 15px;
        }
        
        .card-header h2 {
            color: white;
            font-weight: 800;
            font-size: 1.8rem;
            margin: 0;
        }
        
        .card-header p {
            color: rgba(255,255,255,0.8);
            margin-top: 8px;
            font-size: 0.9rem;
        }
        
        .card-body {
            padding: 35px;
        }
        
        .form-group {
            margin-bottom: 24px;
        }
        
        .form-label {
            font-weight: 600;
            color: #1a1c2e;
            margin-bottom: 8px;
            font-size: 0.85rem;
            display: block;
        }
        
        .input-icon {
            position: relative;
        }
        
        .input-icon i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #a0aec0;
            font-size: 1rem;
        }
        
        .form-control {
            border: 2px solid #eef2f6;
            border-radius: 12px;
            padding: 12px 16px 12px 45px;
            font-size: 0.9rem;
            transition: all 0.3s ease;
            width: 100%;
        }
        
        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 4px rgba(102,126,234,0.1);
            outline: none;
        }
        
        .btn-login {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            padding: 14px;
            border-radius: 12px;
            font-weight: 700;
            font-size: 1rem;
            transition: all 0.3s ease;
            width: 100%;
            color: white;
        }
        
        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102,126,234,0.3);
        }
        
        .card-footer {
            background: #f8f9fc;
            padding: 20px;
            text-align: center;
            border-top: 1px solid #eef2f6;
        }
        
        .card-footer a {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
        }
        
        .card-footer a:hover {
            text-decoration: underline;
        }
        
        .alert-custom {
            border-radius: 12px;
            padding: 12px 16px;
            margin-bottom: 20px;
            border: none;
        }
        
        .alert-success-custom {
            background: #dcfce7;
            color: #166534;
        }
        
        .alert-danger-custom {
            background: #fee2e2;
            color: #991b1b;
        }
        
        .forgot-password {
            text-align: right;
            margin-top: -15px;
            margin-bottom: 20px;
        }
        
        .forgot-password a {
            font-size: 0.8rem;
            color: #718096;
            text-decoration: none;
        }
        
        .forgot-password a:hover {
            color: #667eea;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-5 col-lg-4">
            <div class="login-card">
                <div class="card-header">
                    <i class="fas fa-guitar"></i>
                    <h2>Welcome!</h2>
                    <p>Sign in to continue learning</p>
                </div>
                <div class="card-body">
                    
                    <!-- Logout success message -->
                    <c:if test="${param.logout != null}">
					    <div class="alert alert-success">
					        <i class="fas fa-check-circle"></i> You have been successfully logged out!
					    </div>
					</c:if>

                    <!-- Registration success message -->
                    <c:if test="${param.registered != null}">
                        <div class="alert-custom alert-success-custom">
                            <i class="fas fa-check-circle"></i> Registration successful! Please login.
                        </div>
                    </c:if>

                    <!-- Error message -->
                    <c:if test="${not empty errorMessage}">
                        <div class="alert-custom alert-danger-custom">
                            <i class="fas fa-exclamation-circle"></i> ${errorMessage}
                        </div>
                    </c:if>

                    <!-- Login form -->
                    <form action="login" method="post">
                        <div class="form-group">
                            <label class="form-label">
                                <i class="fas fa-envelope"></i> Email Address
                            </label>
                            <div class="input-icon">
                                <i class="fas fa-envelope"></i>
                                <input type="email" class="form-control" id="email" name="email" placeholder="Enter your email" required>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">
                                <i class="fas fa-lock"></i> Password
                            </label>
                            <div class="input-icon">
                                <i class="fas fa-lock"></i>
                                <input type="password" class="form-control" id="password" name="password" placeholder="Enter your password" required>
                            </div>
                        </div>
                        
                        <div class="forgot-password">
                            <a href="#"><i class="fas fa-question-circle"></i> Forgot password?</a>
                        </div>

                        <button type="submit" class="btn-login">
                            <i class="fas fa-sign-in-alt"></i> Login
                        </button>
                    </form>
                </div>
                <div class="card-footer">
                    <small>
                        Don't have an account? 
                        <a href="register">Create free account</a>
                    </small>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    // Add floating label effect
    document.querySelectorAll('.form-control').forEach(input => {
        input.addEventListener('focus', function() {
            this.parentElement.classList.add('focused');
        });
    });
</script>
</body>
</html>