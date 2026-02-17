<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Login - Ocean View Resort</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            body {
                background-color: #f4f7f6;
                display: flex;
                align-items: center;
                justify-content: center;
                height: 100vh;
                margin: 0;
            }

            .login-card {
                border-radius: 15px;
                box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
                width: 100%;
                max-width: 400px;
                padding: 2rem;
                background: white;
            }

            .btn-primary {
                background-color: #00695c;
                border-color: #00695c;
            }

            .btn-primary:hover {
                background-color: #004d40;
                border-color: #004d40;
            }

            .brand-text {
                color: #00695c;
                font-weight: bold;
                text-align: center;
                font-size: 1.5rem;
                margin-bottom: 1rem;
            }
        </style>
    </head>

    <body>
        <div class="login-card">
            <div class="brand-text">Ocean View Resort</div>
            <h4 class="text-center mb-4">Staff Sign In</h4>

            <% if (request.getParameter("error") !=null) { %>
                <div class="alert alert-danger">Invalid username or password.</div>
                <% } %>
                    <% if (request.getParameter("logout") !=null) { %>
                        <div class="alert alert-success">You have been logged out.</div>
                        <% } %>

                            <form action="/login" method="post">
                                <div class="mb-3">
                                    <label for="username" class="form-label">Username</label>
                                    <input type="text" class="form-control" id="username" name="username" required
                                        autofocus>
                                </div>
                                <div class="mb-3">
                                    <label for="password" class="form-label">Password</label>
                                    <input type="password" class="form-control" id="password" name="password" required>
                                </div>
                                <button type="submit" class="btn btn-primary w-100 py-2">Login</button>
                            </form>
                            <div class="mt-3 text-center text-muted">
                                <small>Default Admin: admin / admin123</small>
                            </div>
        </div>
    </body>

    </html>