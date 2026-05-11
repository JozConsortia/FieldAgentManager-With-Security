<%@page import="za.ac.tut.model.entity.FiledAgent"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Agent List - NSA</title>
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Segoe UI', sans-serif;
            }
            body {
                background: #f1f5f9;
                padding: 40px 20px;
            }
            .container {
                max-width: 1300px;
                margin: 0 auto;
                background: white;
                border-radius: 30px;
                padding: 30px;
                box-shadow: 0 20px 35px rgba(0,0,0,0.1);
            }
            .top-bar {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 25px;
                flex-wrap: wrap;
            }
            .top-bar h2 {
                color: #1e3a8a;
                font-size: 1.8rem;
            }
            .logout {
                background: #dc2626;
                color: white;
                padding: 8px 25px;
                border-radius: 40px;
                text-decoration: none;
                font-weight: bold;
                transition: 0.3s;
            }
            .logout:hover {
                background: #b91c1c;
            }
            .count {
                background: #e2e8f0;
                display: inline-block;
                padding: 6px 18px;
                border-radius: 40px;
                margin-bottom: 20px;
                font-weight: bold;
            }
            table {
                width: 100%;
                border-collapse: collapse;
                overflow-x: auto;
                display: block;
            }
            th, td {
                padding: 14px 10px;
                text-align: left;
                border-bottom: 1px solid #e2e8f0;
            }
            th {
                background: #2563eb;
                color: white;
                border-radius: 20px 20px 0 0;
            }
            tr:hover {
                background: #f8fafc;
            }
            .links {
                margin-top: 30px;
                display: flex;
                gap: 20px;
            }
            .links a {
                text-decoration: none;
                background: #2563eb;
                color: white;
                padding: 10px 25px;
                border-radius: 40px;
                transition: 0.3s;
            }
            .links a:hover {
                background: #1d4ed8;
                transform: translateY(-2px);
            }
            @media (max-width: 800px) {
                .container { padding: 20px; }
                th, td { font-size: 0.85rem; padding: 10px; }
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="top-bar">
                <h2><%= request.getAttribute("title") %></h2>
                <a href="LogoutServlet" class="logout">Logout</a>
            </div>
            <div class="count">📊 Total Count: <%= request.getAttribute("count") %></div>
            <div style="overflow-x: auto;">
                <table>
                    <thead>
                        <tr><th>ID</th><th>Name</th><th>Age</th><th>Gender</th><th>DOB</th><th>Marital Status</th><th>Creation Date</th></tr>
                    </thead>
                    <tbody>
                        <%
                            List<FiledAgent> agents = (List<FiledAgent>) request.getAttribute("agents");
                            if (agents != null && !agents.isEmpty()) {
                                for (FiledAgent a : agents) {
                        %>
                        <tr>
                            <td><%= a.getId() %></td>
                            <td><%= a.getName() %></td>
                            <td><%= a.getAge() %></td>
                            <td><%= a.getGender() %></td>
                            <td><%= a.getDob() %></td>
                            <td><%= a.getMaritalStatus() %></td>
                            <td><%= a.getCreationDate() %></td>
                        </tr>
                        <%      }
                            } else { %>
                        <td><td colspan="7" style="text-align:center;">No agents found.</td></tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
            <div class="links">
                <a href="managerDashboard.jsp">Back to Dashboard</a>
                <a href="index.html">Home</a>
            </div>
        </div>
    </body>
</html>