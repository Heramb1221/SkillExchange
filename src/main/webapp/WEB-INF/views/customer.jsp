<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.heramb.model.Exchange"%>
<%@ page import="com.heramb.model.User"%>
<%@ page import="com.heramb.model.Credit"%>
<%@ page import="com.heramb.dao.ExchangeDao"%>
<%@ page import="com.heramb.enums.ExchangeStatus"%>
<%@ page import="java.util.*, com.heramb.model.*, com.heramb.dao.*" %>

<%@ page
	import="java.util.*, com.heramb.model.Skill, com.heramb.dao.SkillDao"%>

<%
    // --- Fetch data from request attributes (populated in controller) ---
    User loggedInUser = (User) session.getAttribute("loggedInUser");
    Long loggedInUserId = (loggedInUser != null) ? loggedInUser.getId() : null;

    List<Exchange> exchanges = (List<Exchange>) request.getAttribute("exchangesList");
    List<Skill> skillsOffered = (List<Skill>) request.getAttribute("skillsOffered");
    List<Skill> skillsWanted = (List<Skill>) request.getAttribute("skillsWanted");
    Credit credit = (Credit) request.getAttribute("credit");
    List<Credit> transactions = (List<Credit>) request.getAttribute("transactions");
    List<Rating> ratings = (List<Rating>) request.getAttribute("ratings");
    Double avgRating = (Double) request.getAttribute("rating");
    
    // New exchange request data
    List<Exchange> incomingRequests = (List<Exchange>) request.getAttribute("incomingRequests");
    List<Exchange> outgoingRequests = (List<Exchange>) request.getAttribute("outgoingRequests");

    if (avgRating == null) {
        avgRating = 0.0;
    }

    int currentBalance = (credit != null) ? credit.getCurrentBalance() : 0;
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Dashboard | SkillSwap</title>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Orbitron:wght@400;700;900&display=swap"
	rel="stylesheet">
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

.user-info {
	display: flex;
	align-items: center;
	gap: 15px;
}

.user-avatar {
	width: 40px;
	height: 40px;
	border-radius: 50%;
	background: linear-gradient(90deg, var(--primary), var(--secondary));
	display: flex;
	align-items: center;
	justify-content: center;
	font-weight: bold;
}

.user-details {
	text-align: right;
}

.user-name {
	font-weight: 600;
	color: var(--light);
}

.user-status {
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

/* Welcome Card */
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

.user-stats {
	display: flex;
	gap: 30px;
}

.stat {
	text-align: center;
}

.stat-value {
	font-size: 1.5rem;
	font-weight: 700;
	color: var(--primary);
}

.stat-label {
	font-size: 0.9rem;
	color: var(--gray);
}

/* Skills Section */
.skills-section {
	margin-bottom: 30px;
}

.section-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 20px;
}

.section-title {
	font-size: 1.5rem;
	color: var(--light);
}

.btn {
	padding: 10px 20px;
	border-radius: 30px;
	font-weight: 600;
	cursor: pointer;
	transition: all 0.3s ease;
	border: none;
	font-size: 14px;
}

.btn-primary {
	background: var(--primary);
	color: var(--darker);
}

.btn-primary:hover {
	background: transparent;
	color: var(--primary);
	border: 2px solid var(--primary);
	box-shadow: var(--glow);
}

.skills-grid {
	display: grid;
	grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
	gap: 20px;
}

.skill-card {
	background: var(--card-bg);
	border-radius: 15px;
	padding: 20px;
	border: 1px solid rgba(255, 255, 255, 0.1);
	transition: all 0.3s ease;
	animation: slideUp 0.5s ease;
}

.skill-card:hover {
	transform: translateY(-5px);
	border-color: var(--primary);
	box-shadow: var(--glow);
}

.skill-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 15px;
}

.skill-name {
	font-size: 1.2rem;
	font-weight: 600;
	color: var(--light);
}

.skill-category {
	font-size: 0.9rem;
	color: var(--gray);
	background: rgba(255, 255, 255, 0.1);
	padding: 3px 10px;
	border-radius: 15px;
}

.skill-description {
	color: var(--gray);
	margin-bottom: 15px;
	font-size: 0.9rem;
}

.skill-meta {
	display: flex;
	justify-content: space-between;
	margin-bottom: 15px;
	font-size: 0.8rem;
	color: var(--gray);
}

.skill-actions {
	display: flex;
	gap: 10px;
}

.btn-small {
	padding: 6px 12px;
	border-radius: 5px;
	font-size: 12px;
	font-weight: 600;
	cursor: pointer;
	transition: all 0.3s ease;
	border: none;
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

.btn-remove {
	background: rgba(255, 0, 136, 0.2);
	color: var(--accent);
	border: 1px solid var(--accent);
}

.btn-remove:hover {
	background: var(--accent);
	color: var(--light);
}

/* Credits Section */
.credits-section {
	margin-bottom: 30px;
}

.balance-card {
	background: var(--card-bg);
	border-radius: 15px;
	padding: 25px;
	margin-bottom: 20px;
	border: 1px solid rgba(255, 255, 255, 0.1);
	text-align: center;
}

.balance-label {
	font-size: 1rem;
	color: var(--gray);
	margin-bottom: 10px;
}

.balance-amount {
	font-size: 3rem;
	font-weight: 700;
	background: linear-gradient(90deg, var(--primary), var(--secondary));
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
}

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
}

.table-title {
	font-size: 1.2rem;
	font-weight: 600;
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

.credit-positive {
	color: var(--primary);
}

.credit-negative {
	color: var(--accent);
}

/* Ratings Section */
.ratings-section {
	margin-bottom: 30px;
}

.rating-summary {
	display: flex;
	align-items: center;
	gap: 20px;
	margin-bottom: 30px;
}

.rating-stars {
	font-size: 2.5rem;
	color: var(--primary);
}

.rating-details h3 {
	font-size: 1.5rem;
	margin-bottom: 5px;
	color: var(--light);
}

.rating-details p {
	color: var(--gray);
}

.feedback-card {
	background: var(--card-bg);
	border-radius: 15px;
	padding: 20px;
	margin-bottom: 15px;
	border: 1px solid rgba(255, 255, 255, 0.1);
}

.feedback-header {
	display: flex;
	justify-content: space-between;
	margin-bottom: 10px;
}

.feedback-user {
	font-weight: 600;
	color: var(--light);
}

.feedback-date {
	color: var(--gray);
	font-size: 0.9rem;
}

.feedback-stars {
	color: var(--primary);
	margin-bottom: 10px;
}

.feedback-text {
	color: var(--gray);
}

/* Reports Section */
.reports-section {
	margin-bottom: 30px;
}

.exchange-card {
	background: var(--card-bg);
	border-radius: 15px;
	padding: 20px;
	margin-bottom: 15px;
	border: 1px solid rgba(255, 255, 255, 0.1);
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.exchange-info h4 {
	font-size: 1.1rem;
	margin-bottom: 5px;
	color: var(--light);
}

.exchange-details {
	color: var(--gray);
	font-size: 0.9rem;
}

.exchange-actions {
	display: flex;
	gap: 10px;
}

.btn-download {
	background: rgba(0, 255, 136, 0.2);
	color: var(--primary);
	border: 1px solid var(--primary);
}

.btn-download:hover {
	background: var(--primary);
	color: var(--darker);
}

/* Exchange Requests Section */
.exchange-requests-section {
	margin-bottom: 30px;
}

.request-card {
	background: var(--card-bg);
	border-radius: 15px;
	padding: 20px;
	margin-bottom: 15px;
	border: 1px solid rgba(255, 255, 255, 0.1);
	transition: all 0.3s ease;
}

.request-card:hover {
	transform: translateY(-5px);
	border-color: var(--primary);
	box-shadow: var(--glow);
}

.request-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 15px;
}

.request-title {
	font-size: 1.1rem;
	font-weight: 600;
	color: var(--light);
}

.request-status {
	padding: 5px 10px;
	border-radius: 15px;
	font-size: 0.8rem;
	font-weight: 600;
}

.status-pending {
	background: rgba(255, 170, 0, 0.2);
	color: #ffaa00;
}

.status-accepted {
	background: rgba(0, 255, 136, 0.2);
	color: var(--primary);
}

.status-rejected {
	background: rgba(255, 0, 136, 0.2);
	color: var(--accent);
}

.request-details {
	color: var(--gray);
	font-size: 0.9rem;
	margin-bottom: 15px;
}

.request-actions {
	display: flex;
	gap: 10px;
}

.btn-accept {
	background: rgba(0, 255, 136, 0.2);
	color: var(--primary);
	border: 1px solid var(--primary);
}

.btn-accept:hover {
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

.btn-view {
	background: rgba(0, 136, 255, 0.2);
	color: var(--secondary);
	border: 1px solid var(--secondary);
}

.btn-view:hover {
	background: var(--secondary);
	color: var(--light);
}

/* Account Section */
.account-section {
	margin-bottom: 30px;
}

.account-card {
	background: var(--card-bg);
	border-radius: 15px;
	padding: 25px;
	border: 1px solid rgba(255, 255, 255, 0.1);
}

.form-group {
	margin-bottom: 20px;
}

.form-label {
	display: block;
	margin-bottom: 8px;
	color: var(--light);
	font-weight: 500;
}

.form-input {
	width: 100%;
	padding: 12px 15px;
	background: rgba(10, 10, 22, 0.7);
	border: 1px solid rgba(255, 255, 255, 0.1);
	border-radius: 10px;
	color: var(--light);
	font-size: 1rem;
	transition: all 0.3s ease;
}

.form-input:focus {
	outline: none;
	border: 1px solid var(--primary);
	box-shadow: var(--glow);
}

.btn-account {
	background: var(--primary);
	color: var(--darker);
	padding: 12px 25px;
	border-radius: 30px;
	font-weight: 600;
	cursor: pointer;
	transition: all 0.3s ease;
	border: none;
	margin-right: 10px;
}

.btn-account:hover {
	background: transparent;
	color: var(--primary);
	border: 2px solid var(--primary);
	box-shadow: var(--glow);
}

.btn-logout {
	background: transparent;
	color: var(--accent);
	border: 2px solid var(--accent);
	padding: 12px 25px;
	border-radius: 30px;
	font-weight: 600;
	cursor: pointer;
	transition: all 0.3s ease;
}

.btn-logout:hover {
	background: var(--accent);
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
	.skills-grid {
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
	.skills-grid {
		grid-template-columns: 1fr;
	}
	.welcome-header {
		flex-direction: column;
		align-items: flex-start;
		gap: 15px;
	}
	.user-stats {
		width: 100%;
		justify-content: space-between;
	}
	.exchange-card, .request-card {
		flex-direction: column;
		align-items: flex-start;
		gap: 15px;
	}
	.exchange-actions, .request-actions {
		width: 100%;
		justify-content: flex-end;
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
					<i class="fas fa-exchange-alt"></i> <span>SkillSwap</span>
				</div>
				<div class="user-info">
					<div class="user-details">
						<div class="user-name"><%=request.getAttribute("userName")%></div>
						<div class="user-status">Active Member</div>
					</div>
					<div class="user-avatar">User</div>
				</div>
			</nav>
		</div>
	</header>

	<!-- Dashboard -->
	<div class="dashboard">
		<!-- Sidebar -->
		<aside class="sidebar">
			<ul class="sidebar-menu">
				<li class="menu-item"><a href="#" class="menu-link active"
					data-page="dashboard"> <i class="fas fa-tachometer-alt"></i> <span
						class="menu-text">Dashboard</span>
				</a></li>
				<li class="menu-item"><a href="#" class="menu-link"
					data-page="skills"> <i class="fas fa-tools"></i> <span
						class="menu-text">My Skills</span>
				</a></li>
				<li class="menu-item"><a href="#" class="menu-link"
					data-page="exchanges"> <i class="fas fa-exchange-alt"></i> <span
						class="menu-text">Exchange Requests</span>
				</a></li>
				<li class="menu-item"><a href="#" class="menu-link"
					data-page="credits"> <i class="fas fa-coins"></i> <span
						class="menu-text">Credits & Transactions</span>
				</a></li>
				<li class="menu-item"><a href="#" class="menu-link"
					data-page="ratings"> <i class="fas fa-star"></i> <span
						class="menu-text">Ratings & Feedback</span>
				</a></li>
				<li class="menu-item"><a href="#" class="menu-link"
					data-page="account"> <i class="fas fa-user-cog"></i> <span
						class="menu-text">Account Settings</span>
				</a></li>
			</ul>
		</aside>

		<!-- Main Content -->
		<main class="main-content">
			<!-- Dashboard Overview -->
			<section id="dashboard-page" class="page-content active">
				<h1 class="page-title">
					<i class="fas fa-tachometer-alt"></i> Dashboard Overview
				</h1>

				<!-- Welcome Card -->
				<div class="welcome-card">
					<div class="welcome-header">
						<div class="welcome-text">
							<h2>
								Welcome back,
								<%=request.getAttribute("userName")%>!
							</h2>
							<p>Here's your current activity and stats on SkillSwap.</p>
						</div>
						<div class="user-stats">
							<div class="stat">
								<div class="stat-value"><%=request.getAttribute("credits")%></div>
								<div class="stat-label">Credits</div>
							</div>
							<div class="stat">
								<div class="stat-value"><%=request.getAttribute("rating")%></div>
								<div class="stat-label">Rating</div>
							</div>
							<div class="stat">
								<div class="stat-value"><%=request.getAttribute("exchangesCount")%></div>
								<div class="stat-label">Exchanges</div>
							</div>
						</div>
					</div>
				</div>

				<!-- Quick Actions -->
				<h2 class="page-title">
					<i class="fas fa-bolt"></i> Quick Actions
				</h2>
				<div
					style="display: flex; gap: 15px; margin-bottom: 30px; flex-wrap: wrap;">
					<button class="btn btn-primary">
						<i class="fas fa-plus"></i> Add New Skill
					</button>
					<button class="btn btn-primary">
						<i class="fas fa-search"></i> Find Skills to Learn
					</button>
					<button class="btn btn-primary">
						<i class="fas fa-exchange-alt"></i> Start New Exchange
					</button>
				</div>

				<!-- Recent Activity -->
				<h2 class="page-title">
					<i class="fas fa-history"></i> Recent Activity
				</h2>
				<div class="data-table">
					<div class="table-header">
						<div class="table-title">Latest Exchanges</div>
					</div>
					<table>
						<thead>
							<tr>
								<th>Date</th>
								<th>Type</th>
								<th>Skill</th>
								<th>Partner</th>
								<th>Status</th>
							</tr>
						</thead>
						<tbody>
							<%
								for (Exchange e : exchanges) {
									// Determine type: taught or learned
									String type = e.getFromUserId().equals(loggedInUserId) ? "Taught" : "Learned";

									// Determine partner name (assume a method getUserById exists)
									// For demo, just showing ID
									Long partnerId = e.getFromUserId().equals(loggedInUserId) ? e.getToUserId() : e.getFromUserId();
									String partnerName = "User " + partnerId; // Replace with actual user fetch

									// Skill name (assume skill ID maps to skill name; for demo using ID)
									Long skillId = e.getFromUserId().equals(loggedInUserId)
											? e.getSkillOfferedId()
											: e.getSkillRequestedId();
									String skillName = "Skill " + skillId;

									// Status
									String status = e.getStatus().toString();
							%>
							<tr>
								<td><%=e.getExchangeDate()%></td>
								<td><%=type%></td>
								<td><%=skillName%></td>
								<td><%=partnerName%></td>
								<td><%=status%></td>
							</tr>
							<%
								}
							%>
						</tbody>
					</table>
				</div>
			</section>

			<!-- My Skills Page -->
			<section id="skills-page" class="page-content">
				<h1 class="page-title">
					<i class="fas fa-tools"></i> My Skills
				</h1>

				<!-- Skills I Offer -->
				<div class="skills-section">
					<div class="section-header">
						<h2 class="section-title">Skills I Offer</h2>
						<button class="btn btn-primary">
							<i class="fas fa-plus"></i> Add New Skill
						</button>
					</div>
					<div class="skills-grid">
						<%
							for (Skill skill : skillsOffered) {
						%>
						<div class="skill-card">
							<div class="skill-header">
								<div class="skill-name"><%=skill.getSkillName()%></div>
								<div class="skill-category"><%=skill.getCategory()%></div>
							</div>
							<div class="skill-description"><%=skill.getDescription() != null ? skill.getDescription() : "No description provided"%></div>
							<div class="skill-meta">
								<span><i class="fas fa-map-marker-alt"></i> <%=skill.getLocation() != null ? skill.getLocation() : "N/A"%></span>
								<span><i class="fas fa-calendar-alt"></i> <%=skill.getCreatedDate()%></span>
							</div>
							<div class="skill-actions">
								<button class="btn-small btn-edit">Edit</button>
								<button class="btn-small btn-remove">Remove</button>
							</div>
						</div>
						<%
							}
						%>
					</div>
				</div>

				<!-- Skills I Want to Learn -->
				<div class="skills-section">
					<div class="section-header">
						<h2 class="section-title">Skills I Want to Learn</h2>
						<button class="btn btn-primary">
							<i class="fas fa-plus"></i> Add Skill to Learn
						</button>
					</div>
					<div class="skills-grid">
						<%
							for (Skill skill : skillsWanted) {
						%>
						<div class="skill-card">
							<div class="skill-header">
								<div class="skill-name"><%=skill.getSkillName()%></div>
								<div class="skill-category"><%=skill.getCategory()%></div>
							</div>
							<div class="skill-description"><%=skill.getDescription() != null ? skill.getDescription() : "No description provided"%></div>
							<div class="skill-meta">
								<span><i class="fas fa-map-marker-alt"></i> <%=skill.getLocation() != null ? skill.getLocation() : "N/A"%></span>
								<span><i class="fas fa-calendar-alt"></i> <%=skill.getCreatedDate()%></span>
							</div>
							<div class="skill-actions">
								<button class="btn-small btn-edit">Edit</button>
								<button class="btn-small btn-remove">Remove</button>
							</div>
						</div>
						<%
							}
						%>
					</div>
				</div>
			</section>

			<!-- Exchange Requests Page -->
			<section id="exchanges-page" class="page-content">
				<h1 class="page-title">
					<i class="fas fa-exchange-alt"></i> Exchange Requests
				</h1>

				<!-- Incoming Exchange Requests -->
<div class="exchange-requests-section">
    <div class="section-header">
        <h2 class="section-title">Incoming Exchange Requests</h2>
    </div>
    
    <%
        if (incomingRequests != null && !incomingRequests.isEmpty()) {
            for (Exchange req : incomingRequests) {
                String senderName = "User " + req.getFromUserId();
                String skillName = "Skill " + req.getSkillRequestedId();
    %>
    <div class="request-card">
        <div class="request-header">
            <div class="request-title">Exchange Request for <%=skillName%></div>
            <div class="request-status status-<%=req.getStatus().toString().toLowerCase()%>"><%=req.getStatus()%></div>
        </div>
        <div class="request-details">
            From: <%=senderName%> | Skill: <%=skillName%> | Date: <%=req.getExchangeDate()%>
        </div>
        <div class="request-actions">
            <% if ("PENDING".equals(req.getStatus().toString())) { %>
            <form action="updateExchangeStatus" method="post" style="display:inline;">
                <input type="hidden" name="exchangeId" value="<%= req.getId() %>" />
                <button type="submit" name="action" value="accept" class="btn-small btn-accept">Accept</button>
                <button type="submit" name="action" value="reject" class="btn-small btn-reject">Reject</button>
            </form>
            <% } %>
        </div>
    </div>
    <%
            }
        } else {
    %>
    <div class="request-card">
        <div class="request-details" style="text-align: center; padding: 20px;">
            No incoming exchange requests at this time.
        </div>
    </div>
    <%
        }
    %>
</div>

<!-- Available Skills Section -->
<div class="exchange-requests-section">
    <div class="section-header">
        <h2 class="section-title">Available Skills</h2>
    </div>
    
    <%
    List<Skill> availableSkills = (List<Skill>) request.getAttribute("availableSkills");
        if (availableSkills != null && !availableSkills.isEmpty()) {
            for (Skill skill : availableSkills) {
                String skillOwner = "User " + skill.getUserId();
    %>
    <div class="request-card">
        <div class="request-header">
            <div class="request-title"><%= skill.getSkillName() %></div>
        </div>
        <div class="request-details">
            Offered by: <%= skillOwner %> | Category: <%= skill.getCategory() %> | Location: <%= skill.getLocation() %>
        </div>
        <div class="request-actions">
            <form action="sendExchangeRequest" method="post" style="display:inline;">
                <input type="hidden" name="skillId" value="<%= skill.getId() %>" />
                <button type="submit" class="btn-small btn-accept">Send Request</button>
            </form>
        </div>
    </div>
    <%
            }
        } else {
    %>
    <div class="request-card">
        <div class="request-details" style="text-align: center; padding: 20px;">
            No skills available right now.
        </div>
    </div>
    <%
        }
    %>
</div>
			</section>

			<!-- Credits & Transactions Page -->
			<section id="credits-page" class="page-content">
				<h1 class="page-title">
					<i class="fas fa-coins"></i> Credits & Transactions
				</h1>

				<div class="balance-card">
					<div class="balance-label">Your Current Balance</div>
					<div class="balance-amount">
						<%=request.getAttribute("credits")%>
						Credits
					</div>
				</div>

				<div class="data-table">
					<div class="table-header">
						<div class="table-title">Transaction History</div>
					</div>
					<table>
						<thead>
							<tr>
								<th>Date</th>
								<th>Description</th>
								<th>Debit/Credit</th>
								<th>Balance</th>
							</tr>
						</thead>
						<tbody>
							<%
								if (transactions != null) {
									for (Credit t : transactions) {
										String type = (t.getEarned() > 0) ? "credit-positive" : "credit-negative";
										int amount = (t.getEarned() > 0) ? t.getEarned() : -t.getSpent();
							%>
							<tr>
								<td><%=java.time.LocalDate.now()%></td>
								<!-- Or transaction date if available -->
								<td><%=(t.getEarned() > 0) ? "Earned credits" : "Spent credits"%>
								</td>
								<td class="<%=type%>"><%=(amount > 0) ? "+" + amount : amount%>
								</td>
								<td><%=t.getCurrentBalance()%></td>
							</tr>
							<%
									}
								}
							%>
						</tbody>
					</table>
				</div>
			</section>

			<!-- Ratings & Feedback Page -->
			<section id="ratings-page" class="page-content">
				<h1 class="page-title">
					<i class="fas fa-star"></i> Ratings & Feedback
				</h1>

				<div class="rating-summary">
					<div class="rating-stars">
						<%
							// Display stars based on avgRating
							int fullStars = avgRating.intValue();
							int emptyStars = 5 - fullStars;
							for (int i = 0; i < fullStars; i++) {
								out.print("★");
							}
							for (int i = 0; i < emptyStars; i++) {
								out.print("☆");
							}
						%>
					</div>
					<div class="rating-details">
						<h3><%=String.format("%.1f", avgRating)%>
							Average Rating
						</h3>
						<p>
							Based on
							<%=ratings.size()%>
							exchanges completed
						</p>
					</div>
				</div>

				<h2 class="section-title">Recent Feedback</h2>

				<%
					for (Rating rating : ratings) {
				%>
				<div class="feedback-card">
					<div class="feedback-header">
						<div class="feedback-user">
							User ID:
							<%=rating.getRatedByUserId()%></div>
						<div class="feedback-date"><%=rating.getDate()%></div>
					</div>
					<div class="feedback-stars">
						<%
							int stars = rating.getRating();
								for (int i = 0; i < stars; i++) {
									out.print("★");
								}
								for (int i = 0; i < 5 - stars; i++) {
									out.print("☆");
								}
						%>
					</div>
					<div class="feedback-text"><%=rating.getReviewText()%></div>
				</div>
				<%
					}
				%>

				<button class="btn btn-primary" style="margin-top: 20px;">
					<i class="fas fa-list"></i> View All Ratings
				</button>
			</section>

			<!-- Account Settings Page -->
			<section id="account-page" class="page-content">
				<h1 class="page-title">
					<i class="fas fa-user-cog"></i> Account Settings
				</h1>

				<div class="account-card">
					<h2 class="section-title">Change Password</h2>

					<form action="changePassword" method="post">
						<div class="form-group">
							<label class="form-label">Current Password</label> <input
								type="password" class="form-input" name="currentPassword"
								placeholder="Enter your current password" required>
						</div>
						<div class="form-group">
							<label class="form-label">New Password</label> <input
								type="password" class="form-input" name="newPassword"
								placeholder="Enter your new password" required>
						</div>
						<div class="form-group">
							<label class="form-label">Confirm New Password</label> <input
								type="password" class="form-input" name="confirmPassword"
								placeholder="Confirm your new password" required>
						</div>
						<button type="submit" class="btn-account">
							<i class="fas fa-save"></i> Update Password
						</button>
					</form>
				</div>


				<div class="account-card" style="margin-top: 30px;">
					<h2 class="section-title">Account Actions</h2>
					<p style="color: var(--gray); margin-bottom: 20px;">Manage your
						account settings and preferences.</p>
					<button class="btn-account">
						<i class="fas fa-edit"></i> Edit Profile
					</button>
					<button class="btn-account">
						<i class="fas fa-bell"></i> Notification Settings
					</button>
					<button onclick="window.location.href='logout'" class="btn-logout">
						<i class="fas fa-sign-out-alt"></i> Logout
					</button>
				</div>
			</section>
		</main>
	</div>

	<script>
        // Page navigation functionality
        document.addEventListener('DOMContentLoaded', function() {
            const menuLinks = document.querySelectorAll('.menu-link');
            const pageContents = document.querySelectorAll('.page-content');
            
            menuLinks.forEach(link => {
                link.addEventListener('click', function(e) {
                    e.preventDefault();
                    
                    // Remove active class from all links
                    menuLinks.forEach(item => {
                        item.classList.remove('active');
                    });
                    
                    // Add active class to clicked link
                    this.classList.add('active');
                    
                    // Hide all page contents
                    pageContents.forEach(content => {
                        content.classList.remove('active');
                    });
                    
                    // Show the selected page content
                    const pageId = this.getAttribute('data-page') + '-page';
                    document.getElementById(pageId).classList.add('active');
                });
            });
            
            // Button hover effects
            const buttons = document.querySelectorAll('.btn, .btn-small, .btn-account, .btn-logout');
            buttons.forEach(button => {
                button.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-3px)';
                });
                
                button.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0)';
                });
            });
            
            // Skill card interactions
            const skillCards = document.querySelectorAll('.skill-card');
            skillCards.forEach(card => {
                card.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-5px)';
                });
                
                card.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0)';
                });
            });
            
            // Request card interactions
            const requestCards = document.querySelectorAll('.request-card');
            requestCards.forEach(card => {
                card.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-5px)';
                });
                
                card.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0)';
                });
            });
            
            // Add skill functionality
            const addSkillButtons = document.querySelectorAll('.btn-primary');
            addSkillButtons.forEach(button => {
                button.addEventListener('click', function() {
                    if (this.textContent.includes('Add New Skill') || this.textContent.includes('Add Skill to Learn')) {
                        alert('This would open a form to add a new skill in a real implementation.');
                    }
                });
            });
        });
    </script>
</body>
</html>