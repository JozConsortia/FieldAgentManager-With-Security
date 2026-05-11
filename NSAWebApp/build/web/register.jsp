<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Register Agent - NSA</title>
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Segoe UI', sans-serif;
            }
            body {
                min-height: 100vh;
                background: linear-gradient(135deg, #0f172a, #1e3a8a);
                display: flex;
                justify-content: center;
                align-items: center;
                padding: 30px;
            }
            .container {
                background: white;
                max-width: 700px;
                width: 100%;
                padding: 35px;
                border-radius: 30px;
                box-shadow: 0 20px 40px rgba(0,0,0,0.3);
                position: relative;
            }
            .logout-btn {
                position: absolute;
                top: 25px;
                right: 30px;
                background: #dc2626;
                color: white;
                padding: 8px 20px;
                border-radius: 40px;
                text-decoration: none;
                font-weight: bold;
                transition: 0.3s;
            }
            .logout-btn:hover {
                background: #b91c1c;
                transform: translateY(-2px);
            }
            h2 {
                text-align: center;
                color: #1e3a8a;
                margin-bottom: 30px;
                margin-top: 10px;
            }
            .form-group {
                margin-bottom: 20px;
            }
            label {
                display: block;
                font-weight: 600;
                margin-bottom: 8px;
                color: #0f172a;
            }
            input, select {
                width: 100%;
                padding: 12px;
                border: 1px solid #cbd5e1;
                border-radius: 40px;
                font-size: 1rem;
                transition: 0.2s;
            }
            input:focus, select:focus {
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
                margin-top: 10px;
                transition: 0.3s;
            }
            .btn:hover {
                background: #1d4ed8;
                transform: scale(1.02);
            }
            .error {
                background: #fee2e2;
                color: #b91c1c;
                padding: 12px;
                border-radius: 40px;
                margin-bottom: 20px;
                text-align: center;
            }
            .success {
                background: #dcfce7;
                color: #166534;
                padding: 12px;
                border-radius: 40px;
                margin-bottom: 20px;
                text-align: center;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <a href="LogoutServlet" class="logout-btn">Logout</a>
            <h2>Register New Field Agent</h2>
            <% if(request.getAttribute("error") != null) { %>
                <div class="error"><%= request.getAttribute("error") %></div>
            <% } %>
            <% if(request.getAttribute("success") != null) { %>
                <div class="success"><%= request.getAttribute("success") %></div>
            <% } %>
            <form action="AdminServlet" method="post">
                <div class="form-group">
                    <label>Agent ID</label>
                    <input type="text" name="id" required>
                </div>
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="name" required>
                </div>
                <div class="form-group">
                    <label>Gender</label>
                    <select name="gender" required>
                        <option value="M">Male</option>
                        <option value="F">Female</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Date of Birth</label>
                    <input type="date" name="dob" required>
                </div>
                <div class="form-group">
                    <label>Marital Status</label>
                    <select name="maritalStatus" required>
                        <option>Single</option>
                        <option>Married</option>
                        <option>Divorced</option>
                        <option>Widowed</option>
                    </select>
                </div>
                <button type="submit" class="btn">Register Agent</button>
            </form>
        </div>
    </body>
</html>