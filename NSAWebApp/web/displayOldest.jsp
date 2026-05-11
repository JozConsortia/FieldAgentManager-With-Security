<%@page import="za.ac.tut.model.entity.FiledAgent"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Oldest Agent - NSA</title>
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
            .card {
                background: white;
                max-width: 700px;
                width: 100%;
                padding: 35px;
                border-radius: 30px;
                box-shadow: 0 25px 45px rgba(0,0,0,0.3);
                position: relative;
            }
            .logout {
                position: absolute;
                top: 25px;
                right: 30px;
                background: #dc2626;
                color: white;
                padding: 8px 22px;
                border-radius: 40px;
                text-decoration: none;
                font-weight: bold;
                transition: 0.3s;
            }
            .logout:hover {
                background: #b91c1c;
            }
            h2 {
                text-align: center;
                color: #1e3a8a;
                margin-bottom: 30px;
                margin-top: 10px;
            }
            .details {
                background: #f8fafc;
                border-radius: 24px;
                padding: 20px;
                margin: 20px 0;
                line-height: 2;
            }
            .details p {
                border-bottom: 1px solid #e2e8f0;
                padding: 8px 0;
                font-size: 1.05rem;
            }
            .actions {
                display: flex;
                justify-content: space-between;
                margin-top: 25px;
                gap: 15px;
            }
            .actions a {
                text-decoration: none;
                background: #2563eb;
                color: white;
                padding: 12px 20px;
                border-radius: 40px;
                text-align: center;
                flex: 1;
                transition: 0.3s;
                font-weight: bold;
            }
            .actions a:hover {
                background: #1d4ed8;
                transform: translateY(-2px);
            }
        </style>
    </head>
    <body>
        <div class="card">
            <a href="LogoutServlet" class="logout">Logout</a>
            <h2>🏅 The Oldest Field Agent</h2>
            <%
                FiledAgent oldest = (FiledAgent) request.getAttribute("oldestAgent");
                if (oldest != null) {
            %>
            <div class="details">
                <p><strong>ID:</strong> <%= oldest.getId() %></p>
                <p><strong>Name:</strong> <%= oldest.getName() %></p>
                <p><strong>Age:</strong> <%= oldest.getAge() %></p>
                <p><strong>Gender:</strong> <%= oldest.getGender() %></p>
                <p><strong>Date of Birth:</strong> <%= oldest.getDob() %></p>
                <p><strong>Marital Status:</strong> <%= oldest.getMaritalStatus() %></p>
                <p><strong>Creation Date:</strong> <%= oldest.getCreationDate() %></p>
            </div>
            <% } else { %>
                <p style="text-align:center; background:#fee2e2; padding:20px; border-radius:30px;">No agents registered yet.</p>
            <% } %>
            <div class="actions">
                <a href="managerDashboard.jsp">Dashboard</a>
                <a href="index.html">Home</a>
            </div>
        </div>
    </body>
</html>