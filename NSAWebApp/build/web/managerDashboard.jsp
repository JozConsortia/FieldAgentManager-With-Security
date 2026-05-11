<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Manager Dashboard - NSA</title>
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Segoe UI', sans-serif;
            }
            body {
                background: linear-gradient(135deg, #0f172a, #1e3a8a);
                min-height: 100vh;
                padding: 40px 20px;
            }
            .dashboard-container {
                max-width: 1300px;
                margin: 0 auto;
            }
            .header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                color: white;
                margin-bottom: 40px;
                flex-wrap: wrap;
            }
            .header h1 {
                font-size: 2rem;
                text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
            }
            .logout {
                background: #dc2626;
                color: white;
                padding: 10px 28px;
                border-radius: 40px;
                text-decoration: none;
                font-weight: bold;
                transition: 0.3s;
            }
            .logout:hover {
                background: #b91c1c;
                transform: translateY(-2px);
            }
            .grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
                gap: 25px;
            }
            .card {
                background: white;
                border-radius: 28px;
                padding: 25px;
                box-shadow: 0 15px 30px rgba(0,0,0,0.2);
                transition: 0.3s;
            }
            .card:hover {
                transform: translateY(-8px);
            }
            .card h3 {
                color: #1e3a8a;
                margin-bottom: 20px;
                font-size: 1.5rem;
                border-left: 5px solid #2563eb;
                padding-left: 15px;
            }
            input, select {
                width: 100%;
                padding: 12px;
                margin: 8px 0 15px;
                border: 1px solid #cbd5e1;
                border-radius: 40px;
                font-size: 0.95rem;
            }
            button {
                width: 100%;
                background: #2563eb;
                color: white;
                border: none;
                padding: 12px;
                border-radius: 40px;
                font-size: 1rem;
                font-weight: bold;
                cursor: pointer;
                transition: 0.3s;
            }
            button:hover {
                background: #1d4ed8;
                transform: scale(1.02);
            }
            a {
                text-decoration: none;
            }
            @media (max-width: 700px) {
                .header { flex-direction: column; gap: 15px; text-align: center; }
            }
        </style>
    </head>
    <body>
        <div class="dashboard-container">
            <div class="header">
                <h1>📋 Manager Dashboard</h1>
                <a href="LogoutServlet" class="logout">Logout</a>
            </div>
            <div class="grid">
                <div class="card">
                    <h3>All Agents</h3>
                    <a href="ManagerServlet?action=showAll"><button>Show All Agents</button></a>
                </div>
                <div class="card">
                    <h3>Filter by Gender</h3>
                    <form action="ManagerServlet" method="get">
                        <input type="hidden" name="action" value="filterGender">
                        <select name="gender">
                            <option value="M">Male</option>
                            <option value="F">Female</option>
                        </select>
                        <button type="submit">Filter</button>
                    </form>
                </div>
                <div class="card">
                    <h3>Married Agents by Gender</h3>
                    <form action="ManagerServlet" method="get">
                        <input type="hidden" name="action" value="marriedByGender">
                        <select name="marriedGender">
                            <option value="M">Male</option>
                            <option value="F">Female</option>
                        </select>
                        <button type="submit">Show Married</button>
                    </form>
                </div>
                <div class="card">
                    <h3>Age Range + Gender</h3>
                    <form action="ManagerServlet" method="get">
                        <input type="hidden" name="action" value="ageRange">
                        <input type="number" name="minAge" placeholder="Min Age" required>
                        <input type="number" name="maxAge" placeholder="Max Age" required>
                        <select name="ageGender">
                            <option value="M">Male</option>
                            <option value="F">Female</option>
                        </select>
                        <button type="submit">Search</button>
                    </form>
                </div>
                <div class="card">
                    <h3>Oldest Agent</h3>
                    <a href="ManagerServlet?action=oldest"><button>Find Oldest</button></a>
                </div>
            </div>
        </div>
    </body>
</html>