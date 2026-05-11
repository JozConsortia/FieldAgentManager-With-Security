<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login Error</title>
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Segoe UI', sans-serif;
            }
            body {
                height: 100vh;
                background: linear-gradient(135deg, #7f1d1d, #dc2626);
                display: flex;
                justify-content: center;
                align-items: center;
            }
            .error-card {
                background: white;
                width: 450px;
                padding: 40px;
                border-radius: 30px;
                text-align: center;
                box-shadow: 0 20px 35px rgba(0,0,0,0.3);
            }
            h1 {
                color: #b91c1c;
                font-size: 2rem;
                margin-bottom: 15px;
            }
            p {
                color: #334155;
                margin-bottom: 30px;
                font-size: 1.1rem;
            }
            a {
                display: inline-block;
                padding: 12px 28px;
                background: #2563eb;
                color: white;
                text-decoration: none;
                border-radius: 40px;
                font-weight: bold;
                transition: 0.3s;
            }
            a:hover {
                background: #1d4ed8;
                transform: translateY(-2px);
            }
        </style>
    </head>
    <body>
        <div class="error-card">
            <h1>Access Denied</h1>
            <p>Incorrect username or password.</p>
            <a href="index.html">Return to Home</a>
        </div>
    </body>
</html>