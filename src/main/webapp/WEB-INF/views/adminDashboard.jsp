<%@ page import="java.util.List" %>
<%@ page import="com.heramb.model.Exchange" %>
<%@ page import="com.heramb.model.User" %>
<%@ page import="com.heramb.model.Skill" %>
<%@ page import="com.heramb.enums.ExchangeStatus" %>
<%@ page import="com.heramb.enums.Status" %>
<%@ page import="com.heramb.model.Rating" %>
<%@ page import="com.heramb.model.Credit" %>



<%
List<Exchange> exchangeList = (List<Exchange>) request.getAttribute("exchanges");
List<User> userList = (List<User>) request.getAttribute("users");
List<Skill> skillList = (List<Skill>) request.getAttribute("skills");
%>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SkillSwap | Admin Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Orbitron:wght@400;700;900&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #00ff88;
            --secondary: #0088ff;
            --accent: #ff0088;
            --dark: #0a0a16;
            --darker: #050510;
            --light: #f0f8ff;
            --gray: #a0a8c0;
            --card-bg: rgba(16, 18, 32, 0.7);
            --glow: 0 0 20px rgba(0, 255, 136, 0.5);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--darker);
            color: var(--light);
            overflow-x: hidden;
            line-height: 1.6;
        }

        .container {
            width: 100%;
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* Header Styles */
        header {
            background: rgba(10, 10, 22, 0.9);
            backdrop-filter: blur(10px);
            position: fixed;
            width: 100%;
            z-index: 1000;
            border-bottom: 1px solid rgba(0, 255, 136, 0.2);
        }

        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 0;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 10px;
            font-family: 'Orbitron', sans-serif;
            font-weight: 900;
            font-size: 28px;
            color: var(--primary);
            text-shadow: var(--glow);
        }

        .logo i {
            color: var(--secondary);
        }

        .admin-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .admin-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }

        .admin-details {
            text-align: right;
        }

        .admin-name {
            font-weight: 600;
            color: var(--light);
        }

        .admin-role {
            font-size: 14px;
            color: var(--gray);
        }

        /* Dashboard Layout */
        .dashboard {
            display: flex;
            min-height: 100vh;
            padding-top: 80px;
        }

        /* Sidebar */
        .sidebar {
            width: 250px;
            background: var(--dark);
            padding: 30px 0;
            position: fixed;
            height: calc(100vh - 80px);
            overflow-y: auto;
            transition: all 0.3s ease;
        }

        .sidebar-menu {
            list-style: none;
        }

        .menu-item {
            margin-bottom: 5px;
        }

        .menu-link {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 15px 25px;
            color: var(--light);
            text-decoration: none;
            transition: all 0.3s ease;
            border-left: 3px solid transparent;
        }

        .menu-link:hover, .menu-link.active {
            background: rgba(0, 255, 136, 0.1);
            border-left-color: var(--primary);
            color: var(--primary);
        }

        .menu-link i {
            width: 20px;
            text-align: center;
        }

        /* Main Content */
        .main-content {
            flex: 1;
            margin-left: 250px;
            padding: 30px;
            transition: all 0.3s ease;
        }

        .page-title {
            font-family: 'Orbitron', sans-serif;
            font-size: 2rem;
            margin-bottom: 30px;
            color: var(--light);
            display: flex;
            align-items: center;
            gap: 15px;
        }

        /* Dashboard Overview */
        .welcome-card {
            background: var(--card-bg);
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            backdrop-filter: blur(10px);
            animation: fadeIn 0.5s ease;
        }

        .welcome-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .welcome-text h2 {
            font-size: 1.8rem;
            margin-bottom: 5px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .welcome-text p {
            color: var(--gray);
        }

        .last-login {
            color: var(--gray);
            font-size: 14px;
        }

        .metric-details {
            margin-top: 10px;
        }

        .metric-details small {
            color: var(--gray);
            font-size: 12px;
        }

        /* Metrics Cards */
        .metrics-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .metric-card {
            background: var(--card-bg);
            border-radius: 15px;
            padding: 25px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
            animation: slideUp 0.5s ease;
            position: relative;
            overflow: hidden;
        }

        .metric-card:hover {
            transform: translateY(-5px);
            border-color: var(--primary);
            box-shadow: var(--glow);
        }

        .metric-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
        }

        .metric-icon {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            background: rgba(0, 255, 136, 0.1);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 15px;
            font-size: 24px;
            color: var(--primary);
        }

        .metric-value {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 5px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .metric-label {
            color: var(--gray);
            font-size: 16px;
        }

        /* Quick Actions */
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
            gap: 15px;
            margin-bottom: 30px;
        }

        .action-btn {
            background: var(--card-bg);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 10px;
            padding: 20px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
            transition: all 0.3s ease;
            cursor: pointer;
            color: var(--light);
            text-decoration: none;
        }

        .action-btn:hover {
            transform: translateY(-5px);
            border-color: var(--primary);
            box-shadow: var(--glow);
            color: var(--primary);
        }

        .action-btn i {
            font-size: 24px;
            margin-bottom: 10px;
        }

        /* Tables */
        .data-table {
            width: 100%;
            background: var(--card-bg);
            border-radius: 15px;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.1);
            margin-bottom: 30px;
            animation: fadeIn 0.5s ease;
        }

        .table-header {
            padding: 20px;
            background: rgba(10, 10, 22, 0.7);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .table-title {
            font-size: 1.2rem;
            font-weight: 600;
        }

        .table-controls {
            display: flex;
            gap: 15px;
            align-items: center;
        }

        .search-box {
            position: relative;
        }

        .search-box input {
            background: rgba(10, 10, 22, 0.7);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 5px;
            padding: 8px 15px 8px 35px;
            color: var(--light);
            width: 200px;
        }

        .search-box input::placeholder {
            color: var(--gray);
        }

        .search-box i {
            position: absolute;
            left: 10px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gray);
        }

        .filter-btn, .export-btn {
            background: rgba(10, 10, 22, 0.7);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 5px;
            padding: 8px 15px;
            color: var(--light);
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .filter-btn:hover, .export-btn:hover {
            border-color: var(--primary);
            color: var(--primary);
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }

        th {
            background: rgba(10, 10, 22, 0.5);
            font-weight: 600;
            color: var(--primary);
        }

        tr:hover {
            background: rgba(0, 255, 136, 0.05);
        }

        .status {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .status-active {
            background: rgba(0, 255, 136, 0.2);
            color: var(--primary);
        }

        .status-pending {
            background: rgba(255, 170, 0, 0.2);
            color: #ffaa00;
        }

        .status-blocked {
            background: rgba(255, 0, 136, 0.2);
            color: var(--accent);
        }

        .action-buttons {
            display: flex;
            gap: 10px;
        }

        .btn {
            padding: 6px 12px;
            border-radius: 5px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            border: none;
        }

        .btn-approve {
            background: rgba(0, 255, 136, 0.2);
            color: var(--primary);
            border: 1px solid var(--primary);
        }

        .btn-approve:hover {
            background: var(--primary);
            color: var(--darker);
        }

        .btn-reject {
            background: rgba(255, 0, 136, 0.2);
            color: var(--accent);
            border: 1px solid var(--accent);
        }

        .btn-reject:hover {
            background: var(--accent);
            color: var(--light);
        }

        .btn-edit {
            background: rgba(0, 136, 255, 0.2);
            color: var(--secondary);
            border: 1px solid var(--secondary);
        }

        .btn-edit:hover {
            background: var(--secondary);
            color: var(--light);
        }

        /* Page Content */
        .page-content {
            display: none;
            animation: fadeIn 0.5s ease;
        }

        .page-content.active {
            display: block;
        }

        /* Animations */
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        @keyframes slideUp {
            from { transform: translateY(20px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }

        /* Responsive Design */
        @media (max-width: 992px) {
            .sidebar {
                width: 70px;
            }
            
            .sidebar .menu-text {
                display: none;
            }
            
            .main-content {
                margin-left: 70px;
            }
            
            .metrics-grid {
                grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            }
        }

        @media (max-width: 768px) {
            .sidebar {
                width: 100%;
                height: auto;
                position: relative;
                padding: 15px 0;
            }
            
            .main-content {
                margin-left: 0;
            }
            
            .sidebar-menu {
                display: flex;
                overflow-x: auto;
            }
            
            .menu-item {
                margin-bottom: 0;
                margin-right: 10px;
            }
            
            .menu-link {
                padding: 10px 15px;
                white-space: nowrap;
            }
            
            .metrics-grid {
                grid-template-columns: 1fr;
            }
            
            .welcome-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }

            .table-controls {
                flex-direction: column;
                gap: 10px;
            }

            .search-box input {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <header>
        <div class="container">
            <nav class="navbar">
                <div class="logo">
                    <i class="fas fa-exchange-alt"></i>
                    <span>SkillSwap</span>
                </div>
                <div class="admin-info">
                    <div class="admin-details">
                        <div class="admin-name">Admin User</div>
                        <div class="admin-role">Super Administrator</div>
                    </div>
                    <div class="admin-avatar">A</div>
                </div>
            </nav>
        </div>
    </header>

    <!-- Dashboard -->
    <div class="dashboard">
        <!-- Sidebar -->
        <aside class="sidebar">
            <ul class="sidebar-menu">
                <li class="menu-item">
                    <a href="#" class="menu-link active" data-page="dashboard">
                        <i class="fas fa-tachometer-alt"></i>
                        <span class="menu-text">Dashboard</span>
                    </a>
                </li>
                <li class="menu-item">
                    <a href="#" class="menu-link" data-page="users">
                        <i class="fas fa-users"></i>
                        <span class="menu-text">User Management</span>
                    </a>
                </li>
                <li class="menu-item">
                    <a href="#" class="menu-link" data-page="skills">
                        <i class="fas fa-tools"></i>
                        <span class="menu-text">Skill Management</span>
                    </a>
                </li>
                <li class="menu-item">
                    <a href="#" class="menu-link" data-page="exchanges">
                        <i class="fas fa-exchange-alt"></i>
                        <span class="menu-text">Exchange Management</span>
                    </a>
                </li>
                <li class="menu-item">
                    <a href="#" class="menu-link" data-page="ratings">
                        <i class="fas fa-star"></i>
                        <span class="menu-text">Ratings & Feedback</span>
                    </a>
                </li>
                <li class="menu-item">
                    <a href="#" class="menu-link" data-page="credits">
                        <i class="fas fa-coins"></i>
                        <span class="menu-text">Credit Management</span>
                    </a>
                </li>
                <li class="menu-item">
                    <a href="logout" class="menu-link">
                        <i class="fa fa-sign-out"></i>
                        <span class="menu-text">Log Out</span>
                    </a>
                </li>
            </ul>
        </aside>

        <!-- Main Content -->
        <main class="main-content">
            <!-- Dashboard Overview -->
            <section id="dashboard-page" class="page-content active">
                <h1 class="page-title"><i class="fas fa-tachometer-alt"></i> Dashboard Overview</h1>
                
                <!-- Welcome Card -->
                <div class="welcome-card">
                    <div class="welcome-header">
                        <div class="welcome-text">
                            <h2>Welcome back, Admin User!</h2>
                            <p>Here's what's happening with your platform today.</p>
                        </div>
                        <div class="last-login">Last login: Today at 09:42 AM</div>
                    </div>
                </div>
                
                <!-- Metrics Grid -->
                <div class="metrics-grid">
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-users"></i>
                        </div>
                        <div class="metric-value">5,247</div>
                        <div class="metric-label">Total Registered Users</div>
                        <div class="metric-details">
                            <small>Active: 4,892 | Pending: 215 | Blocked: 140</small>
                        </div>
                    </div>
                    
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-tools"></i>
                        </div>
                        <div class="metric-value">12,586</div>
                        <div class="metric-label">Total Skills Listed</div>
                    </div>
                    
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-exchange-alt"></i>
                        </div>
                        <div class="metric-value">8,742</div>
                        <div class="metric-label">Exchanges Completed</div>
                    </div>
                    
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-comments"></i>
                        </div>
                        <div class="metric-value">24,159</div>
                        <div class="metric-label">Messages Exchanged</div>
                    </div>
                    
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-star"></i>
                        </div>
                        <div class="metric-value">6,328</div>
                        <div class="metric-label">Feedback & Reviews</div>
                    </div>
                    
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-coins"></i>
                        </div>
                        <div class="metric-value">42,850</div>
                        <div class="metric-label">Credits in System</div>
                    </div>
                </div>
            </section>
            
            <!-- User Management Page -->
            <section id="users-page" class="page-content">
                <h1 class="page-title"><i class="fas fa-users"></i> User Management</h1>
                
                <div class="data-table">
                    <div class="table-header">
                        <div class="table-title">All Users</div>
                        <div class="table-controls">
                            <div class="search-box">
                                <i class="fas fa-search"></i>
                                <input type="text" placeholder="Search users...">
                            </div>
                            <button class="filter-btn"><i class="fas fa-filter"></i> Filter</button>
                            <button class="export-btn"><i class="fas fa-download"></i> Export</button>
                        </div>
                    </div>
                    <table>
                        <thead>
                            <tr>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Phone</th>
                                <th>Status</th>
                                <th>Role</th>
                                <th>Skills Offered</th>
                                <th>Skills Needed</th>
                                <th>Last Active</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
						    <%
						    List<User> users = (List<User>) request.getAttribute("users");
						    if (users != null && !users.isEmpty()) {
						        for (User user : users) {
						    %>
						    <tr>
						        <td><%= user.getName() %></td>
						        <td><%= user.getEmail() %></td>
						        <td><%= user.getPhone() %></td>
						        <td>
						            <span class="status 
						                <%= (user.getStatus() == Status.ACTIVE) ? "status-active" :
						                    (user.getStatus() == Status.PENDING) ? "status-pending" : "status-blocked" %>">
						                <%= user.getStatus() %>
						            </span>
						        </td>
						        <td><%= user.getRole() %></td>
						        <td><%= user.getSkillsOffered() %></td>
						        <td><%= user.getSkillsNeeded() %></td>
						        <td>
						            <div class="action-buttons">
						                <%
						                    if (user.getStatus() == Status.BLOCKED) {
						                %>
						                    <button class="btn btn-approve">Unblock</button>
						                <%
						                    } else if (user.getStatus() == Status.PENDING) {
						                %>
						                    <button class="btn btn-approve">Approve</button>
						                    <button class="btn btn-reject">Reject</button>
						                <%
						                    } else {
						                %>
						                    <button class="btn btn-reject">Block</button>
						                <%
						                    }
						                %>
						            </div>
						        </td>
						    </tr>
						    <%
						            }
						        } else {
						    %>
						    <tr>
						        <td colspan="8">No users found.</td>
						    </tr>
						    <%
						        }
						    %>
						</tbody>
                    </table>
                </div>
            </section>
            
            <!-- Skill Management Page -->
            <section id="skills-page" class="page-content">
                <h1 class="page-title"><i class="fas fa-tools"></i> Skill Management</h1>
                
                <!-- Skills Overview Metrics -->
                <div class="metrics-grid">
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-laptop-code"></i>
                        </div>
                        <div class="metric-value">3,245</div>
                        <div class="metric-label">Technology Skills</div>
                    </div>
                    
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-palette"></i>
                        </div>
                        <div class="metric-value">2,187</div>
                        <div class="metric-label">Creative Skills</div>
                    </div>
                    
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-dumbbell"></i>
                        </div>
                        <div class="metric-value">1,856</div>
                        <div class="metric-label">Health & Fitness</div>
                    </div>
                    
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-graduation-cap"></i>
                        </div>
                        <div class="metric-value">4,298</div>
                        <div class="metric-label">Educational Skills</div>
                    </div>
                </div>
                
                <div class="data-table">
                    <div class="table-header">
                        <div class="table-title">All Skills</div>
                        <div class="table-controls">
                            <div class="search-box">
                                <i class="fas fa-search"></i>
                                <input type="text" placeholder="Search skills...">
                            </div>
                            <button class="filter-btn"><i class="fas fa-filter"></i> Filter</button>
                            <button class="export-btn"><i class="fas fa-download"></i> Export</button>
                        </div>
                    </div>
                    <table>
                        <thead>
                            <tr>
                                <th>Skill Name</th>
                                <th>Category</th>
                                <th>Offered By</th>
                                <th>Availability</th>
                                <th>Created Date</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
					    <%
					        List<Skill> skills = (List<Skill>) request.getAttribute("skills");
					        if (skills != null && !skills.isEmpty()) {
					            for (Skill skill : skills) {
					    %>
					    <tr>
					        <td><%= skill.getSkillName() %></td>
					        <td><%= skill.getCategory() %></td>
					        <td>
					            <%
					                // If you want to fetch userName from userId, 
					                // you'll need to join with users table or map in controller
					                // For now just print userId
					            %>
					            User ID: <%= skill.getUserId() %>
					        </td>
					        <td><%= skill.getAvailability() ? "Available" : "Not Available" %></td>
					        <td><%= skill.getCreatedDate() %></td>
					        <td>
					            <span class="status 
					                <%= skill.getAvailability() ? "status-active" : "status-pending" %>">
					                <%= skill.getAvailability() ? "Approved" : "Pending" %>
					            </span>
					        </td>
					        <td>
					            <div class="action-buttons">
					                <button class="btn btn-edit">Edit</button>
					                <%
					                    if (skill.getAvailability()) {
					                %>
					                    <button class="btn btn-reject">Delete</button>
					                <%
					                    } else {
					                %>
					                    <button class="btn btn-approve">Approve</button>
					                    <button class="btn btn-reject">Reject</button>
					                <%
					                    }
					                %>
					            </div>
					        </td>
					    </tr>
					    <%
					            }
					        } else {
					    %>
					    <tr>
					        <td colspan="7">No skills found.</td>
					    </tr>
					    <%
					        }
					    %>
					</tbody>
                    </table>
                </div>
            </section>
            
            <!-- Exchange Management Page -->
            <section id="exchanges-page" class="page-content">
                <h1 class="page-title"><i class="fas fa-exchange-alt"></i> Exchange Management</h1>
                
                <!-- Exchange Metrics -->
                <div class="metrics-grid">
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-handshake"></i>
                        </div>
                        <div class="metric-value">8,742</div>
                        <div class="metric-label">Total Exchanges</div>
                        <div class="metric-details">
                            <small>Completed: 7,856 | Active: 642 | Pending: 244</small>
                        </div>
                    </div>
                    
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-clock"></i>
                        </div>
                        <div class="metric-value">244</div>
                        <div class="metric-label">Pending Exchanges</div>
                    </div>
                    
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-check-circle"></i>
                        </div>
                        <div class="metric-value">89.7%</div>
                        <div class="metric-label">Success Rate</div>
                    </div>
                    
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-calendar-day"></i>
                        </div>
                        <div class="metric-value">127</div>
                        <div class="metric-label">Today's Exchanges</div>
                    </div>
                </div>
                
                <div class="data-table">
                    <div class="table-header">
                        <div class="table-title">Exchange Requests</div>
                        <div class="table-controls">
                            <div class="search-box">
                                <i class="fas fa-search"></i>
                                <input type="text" placeholder="Search exchanges...">
                            </div>
                            <button class="filter-btn"><i class="fas fa-filter"></i> Filter</button>
                            <button class="export-btn"><i class="fas fa-download"></i> Export</button>
                        </div>
                    </div>
                    <table>
                        <thead>
                            <tr>
                                <th>From User</th>
                                <th>To User</th>
                                <th>Skill Offered</th>
                                <th>Skill Requested</th>
                                <th>Status</th>
                                <th>Exchange Date</th>
                                <th>Credits Used</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
							<%
							    if (exchangeList != null && !exchangeList.isEmpty()) {
							        for (Exchange exchange : exchangeList) {
							            User fromUser = null;
							            User toUser = null;
							            for (User u : userList) {
							                if (u.getId().equals(exchange.getFromUserId())) fromUser = u;
							                if (u.getId().equals(exchange.getToUserId())) toUser = u;
							            }

							            Skill offeredSkill = null;
							            Skill requestedSkill = null;
							            for (Skill s : skillList) {
							                if (s.getId().equals(exchange.getSkillOfferedId())) offeredSkill = s;
							                if (s.getId().equals(exchange.getSkillRequestedId())) requestedSkill = s;
							            }

							%>
							    <tr>
							        <td><%= (fromUser != null ? fromUser.getName() : "Unknown") %></td>
							        <td><%= (toUser != null ? toUser.getName() : "Unknown") %></td>
							        <td><%= (offeredSkill != null ? offeredSkill.getSkillName() : "Unknown") %></td>
							        <td><%= (requestedSkill != null ? requestedSkill.getSkillName() : "Unknown") %></td>
							        <td>
							            <span class="status 
							                <%= (exchange.getStatus() == ExchangeStatus.COMPLETED) ? "status-active" :
							                     (exchange.getStatus() == ExchangeStatus.PENDING)   ? "status-pending" :
							                     "status-blocked" %>">
							                <%= exchange.getStatus() %>
							            </span>
							        </td>
							        <td><%= exchange.getExchangeDate() %></td>
							        <td><%= exchange.getLocalCreditsUsed() %></td>
							        <td>
							            <div class="action-buttons">
							                <% if (exchange.getStatus() == ExchangeStatus.PENDING) { %>
							                    <button class="btn btn-approve">Approve</button>
							                    <button class="btn btn-reject">Reject</button>
							                <% } else { %>
							                    <button class="btn btn-edit">View Details</button>
							                <% } %>
							            </div>
							        </td>
							    </tr>
							<%
							        }
							    } else {
							%>
							    <tr>
							        <td colspan="8">No exchanges found.</td>
							    </tr>
							<%
							    }
							%>
							</tbody>

                    </table>
                </div>
            </section>
            
            <!-- Ratings & Feedback Page -->
            <section id="ratings-page" class="page-content">
                <h1 class="page-title"><i class="fas fa-star"></i> Ratings & Feedback</h1>
                
                <!-- Rating Metrics -->
                <div class="metrics-grid">
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-star"></i>
                        </div>
                        <div class="metric-value">4.7</div>
                        <div class="metric-label">Average Platform Rating</div>
                    </div>
                    
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-comment"></i>
                        </div>
                        <div class="metric-value">6,328</div>
                        <div class="metric-label">Total Reviews</div>
                    </div>
                    
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-thumbs-up"></i>
                        </div>
                        <div class="metric-value">94.2%</div>
                        <div class="metric-label">Positive Feedback</div>
                    </div>
                    
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-flag"></i>
                        </div>
                        <div class="metric-value">23</div>
                        <div class="metric-label">Flagged Reviews</div>
                    </div>
                </div>
                
                <div class="data-table">
                    <div class="table-header">
                        <div class="table-title">All Ratings & Reviews</div>
                        <div class="table-controls">
                            <div class="search-box">
                                <i class="fas fa-search"></i>
                                <input type="text" placeholder="Search reviews...">
                            </div>
                            <button class="filter-btn"><i class="fas fa-filter"></i> Filter</button>
                            <button class="export-btn"><i class="fas fa-download"></i> Export</button>
                        </div>
                    </div>
                    <table>
                        <thead>
                            <tr>
                                <th>Exchange</th>
                                <th>Rated User</th>
                                <th>Rated By</th>
                                <th>Rating</th>
                                <th>Review Text</th>
                                <th>Date</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
    <%
        List<Rating> ratings = (List<Rating>) request.getAttribute("ratings");
        List<User> usersList = (List<User>) request.getAttribute("users");
        List<Exchange> exchangesList = (List<Exchange>) request.getAttribute("exchanges");

        if (ratings != null && !ratings.isEmpty()) {
            for (Rating rating : ratings) {
                // Find the exchange
                Exchange relatedExchange = null;
                for (Exchange ex : exchangesList) {
                    if (ex.getId().equals(rating.getExchangeId())) {
                        relatedExchange = ex;
                        break;
                    }
                }

                // Find rated user and rater
                User ratedUser = null;
                User ratedBy = null;
                for (User u : usersList) {
                    if (u.getId().equals(rating.getRatedUserId())) {
                        ratedUser = u;
                    }
                    if (u.getId().equals(rating.getRatedByUserId())) {
                        ratedBy = u;
                    }
                }
    %>
    <tr>
        <td><%= (relatedExchange != null ? relatedExchange.getId() : "N/A") %></td>
        <td><%= (ratedUser != null ? ratedUser.getName() : "Unknown") %></td>
        <td><%= (ratedBy != null ? ratedBy.getName() : "Unknown") %></td>
        <td>
            <%
                for (int i = 0; i < rating.getRating(); i++) {
            %>★<%
                }
                for (int i = rating.getRating(); i < 5; i++) {
            %>☆<%
                }
            %>
        </td>
        <td><%= rating.getReviewText() %></td>
        <td><%= rating.getDate() %></td>
        <td><span class="status status-active">Approved</span></td>
        <td>
            <div class="action-buttons">
                <button class="btn btn-edit">View</button>
                <button class="btn btn-reject">Hide</button>
            </div>
        </td>
    </tr>
    <%
            }
        } else {
    %>
    <tr><td colspan="8">No ratings found</td></tr>
    <%
        }
    %>
</tbody>

                    </table>
                </div>
            </section>
            
            <!-- Credit Management Page -->
            <section id="credits-page" class="page-content">
                <h1 class="page-title"><i class="fas fa-coins"></i> Credit Management</h1>
                
                <!-- Credit System Metrics -->
                <div class="metrics-grid">
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-coins"></i>
                        </div>
                        <div class="metric-value">42,850</div>
                        <div class="metric-label">Total Credits in System</div>
                    </div>
                    
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-plus-circle"></i>
                        </div>
                        <div class="metric-value">2,470</div>
                        <div class="metric-label">Credits Earned Today</div>
                    </div>
                    
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-minus-circle"></i>
                        </div>
                        <div class="metric-value">1,845</div>
                        <div class="metric-label">Credits Spent Today</div>
                    </div>
                    
                    <div class="metric-card">
                        <div class="metric-icon">
                            <i class="fas fa-chart-line"></i>
                        </div>
                        <div class="metric-value">+15.2%</div>
                        <div class="metric-label">Credit Flow Growth</div>
                    </div>
                </div>
                
                <div class="data-table">
                    <div class="table-header">
                        <div class="table-title">User Credit Overview</div>
                        <div class="table-controls">
                            <div class="search-box">
                                <i class="fas fa-search"></i>
                                <input type="text" placeholder="Search users...">
                            </div>
                            <button class="filter-btn"><i class="fas fa-filter"></i> Filter</button>
                            <button class="export-btn"><i class="fas fa-download"></i> Export</button>
                        </div>
                    </div>
                    <table>
                        <thead>
                            <tr>
                                <th>User</th>
                                <th>Credits Earned</th>
                                <th>Credits Spent</th>
                                <th>Current Balance</th>
                                <th>Avg. Per Exchange</th>
                                <th>Last Activity</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
							<%
							    List<com.heramb.dao.CreditInfo> creditInfos = 
							        (List<com.heramb.dao.CreditInfo>) request.getAttribute("creditInfos");
							
							    if (creditInfos != null && !creditInfos.isEmpty()) {
							        for (com.heramb.dao.CreditInfo info : creditInfos) {
							            User user = info.getUser();
							            Credit credit = info.getCredit();
							%>
							<tr>
							    <td><%= user.getName() %></td>
							    <td><%= credit.getEarned() %></td>
							    <td><%= credit.getSpent() %></td>
							    <td><%= credit.getCurrentBalance() %></td>
							    <td><%= info.getAvgPerExchange() %></td>
							    <td>
							        <div class="action-buttons">
							            <button class="btn btn-edit">Adjust</button>
							            <button class="btn btn-approve">History</button>
							        </div>
							    </td>
							</tr>
							<%
							        }
							    }
							%>
						</tbody>
                    </table>
                </div>
            </section>
        </main>
    </div>

    <script>
document.addEventListener('DOMContentLoaded', function() {
    const menuLinks = document.querySelectorAll('.menu-link');
    const pageContents = document.querySelectorAll('.page-content');
    
    menuLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            const targetPageAttr = this.getAttribute('data-page');

            if (targetPageAttr) {
                // SPA navigation (prevent reload)
                e.preventDefault();

                // Remove active class from all links
                menuLinks.forEach(l => l.classList.remove('active'));

                // Add active class to clicked link
                this.classList.add('active');

                // Hide all page contents
                pageContents.forEach(page => page.classList.remove('active'));

                // Show selected page
                const targetPage = targetPageAttr + '-page';
                const targetElement = document.getElementById(targetPage);
                if (targetElement) {
                    targetElement.classList.add('active');
                }
            } else {
                // Normal navigation (logout, external links, etc.)
                // No preventDefault -> browser follows href
            }
        });
    });
    
    // Search functionality (safe check)
    const searchInputs = document.querySelectorAll('.search-box input');
    searchInputs.forEach(input => {
        input.addEventListener('input', function() {
            const dataTable = this.closest('.data-table');
            if (!dataTable) return; // safety check
            const table = dataTable.querySelector('table tbody');
            if (!table) return;
            
            const searchTerm = this.value.toLowerCase();
            const rows = table.querySelectorAll('tr');
            
            rows.forEach(row => {
                const text = row.textContent.toLowerCase();
                row.style.display = text.includes(searchTerm) ? '' : 'none';
            });
        });
    });
    
    // Button click handlers for actions
    document.addEventListener('click', function(e) {
        if (e.target.classList.contains('btn')) {
            const action = e.target.textContent.trim();
            const row = e.target.closest('tr');
            const userName = (row && row.cells.length > 0) ? row.cells[0].textContent : 'Unknown';
            
            if (['Approve','Unblock'].includes(action)) {
                alert(`${action} action completed for ${userName}`);
            } else if (['Block','Reject','Delete'].includes(action)) {
                if (confirm(`Are you sure you want to ${action.toLowerCase()} ${userName}?`)) {
                    alert(`${action} action completed for ${userName}`);
                }
            } else if (['Edit','View','View Details','History','Adjust','Monitor'].includes(action)) {
                alert(`Opening ${action.toLowerCase()} view for ${userName}`);
            }
        }
        
        // Quick action buttons
        if (e.target.closest('.action-btn')) {
            const actionText = e.target.closest('.action-btn').querySelector('span').textContent;
            alert(`Executing: ${actionText}`);
        }
        
        // Filter and export buttons
        if (e.target.closest('.filter-btn')) {
            alert('Filter options would open here');
        }
        
        if (e.target.closest('.export-btn')) {
            alert('Export functionality would be triggered here');
        }
    });
    
    // Add some dynamic content updates
    function updateDashboardStats() {
        const metrics = document.querySelectorAll('.metric-value');
        metrics.forEach(metric => {
            const rawText = metric.textContent.replace(/,/g, '').trim();
            const currentValue = parseFloat(rawText);
            if (!isNaN(currentValue)) {
                const change = Math.floor(Math.random() * 10) - 5;
                let newValue = Math.max(0, currentValue + change);
                
                if (rawText.includes('%')) {
                    metric.textContent = newValue + '%';
                } else if (rawText.includes('.')) {
                    metric.textContent = newValue.toFixed(1);
                } else {
                    metric.textContent = newValue.toLocaleString();
                }
            }
        });
    }
    
    // Update stats every 30 seconds for demo purposes
    setInterval(updateDashboardStats, 30000);
    
    // Add hover effects for table rows
    const tableRows = document.querySelectorAll('tbody tr');
    tableRows.forEach(row => {
        row.addEventListener('mouseenter', function() {
            this.style.backgroundColor = 'rgba(0, 255, 136, 0.1)';
        });
        
        row.addEventListener('mouseleave', function() {
            this.style.backgroundColor = '';
        });
    });
    
    // Responsive sidebar toggle for mobile
    const sidebar = document.querySelector('.sidebar');
    if (sidebar && window.innerWidth <= 768) {
        let sidebarVisible = true;
        
        document.addEventListener('click', function(e) {
            if (e.target.closest('.logo')) {
                sidebarVisible = !sidebarVisible;
                sidebar.style.display = sidebarVisible ? 'block' : 'none';
            }
        });
    }
});
</script>

</body>
</html>