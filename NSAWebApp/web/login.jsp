<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>NSA Login</title>
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Segoe UI', sans-serif;
            }
            body {
                height: 100vh;
                background: linear-gradient(135deg, #0f172a, #1e3a8a);
                display: flex;
                justify-content: center;
                align-items: center;
            }
            .card {
                background: white;
                width: 420px;
                padding: 40px 35px;
                border-radius: 30px;
                box-shadow: 0 25px 45px rgba(0,0,0,0.3);
                text-align: center;
                transition: 0.3s;
            }
            .card:hover {
                transform: translateY(-5px);
            }
            h1 {
                color: #1e3a8a;
                margin-bottom: 10px;
            }
            .sub {
                color: #475569;
                margin-bottom: 30px;
                font-size: 0.95rem;
            }
            input {
                width: 100%;
                padding: 14px;
                margin: 10px 0;
                border: 1px solid #cbd5e1;
                border-radius: 40px;
                font-size: 1rem;
                transition: 0.2s;
            }
            input:focus {
                outline: none;
                border-color: #2563eb;
                box-shadow: 0 0 0 3px rgba(37,99,235,0.2);
            }
            .btn {
                width: 100%;
                background: #2563eb;
                color: white;
                border: none;
                padding: 14px;
                border-radius: 40px;
                font-size: 1rem;
                font-weight: bold;
                cursor: pointer;
                margin-top: 15px;
                transition: 0.3s;
            }
            .btn:hover {
                background: #1d4ed8;
                transform: scale(1.02);
            }
        </style>
    </head>
    <body>
        <div class="card">
            <h1>NSA Access</h1>
            <div class="sub">Enter your credentials</div>
            <form action="j_security_check" method="POST">
                <input type="text" name="j_username" placeholder="Username" required>
                <input type="password" name="j_password" placeholder="Password" required>
                <button type="submit" class="btn">Login</button>
            </form>
        </div>
    </body>
</html>