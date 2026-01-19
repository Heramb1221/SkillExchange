<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Community | SkillSwap - Connect with Skill Enthusiasts</title>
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

        .nav-links {
            display: flex;
            gap: 30px;
        }

        .nav-links a {
            color: var(--light);
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
            position: relative;
            padding: 5px 0;
        }

        .nav-links a:hover {
            color: var(--primary);
        }

        .nav-links a::after {
            content: '';
            position: absolute;
            width: 0;
            height: 2px;
            bottom: 0;
            left: 0;
            background: var(--primary);
            transition: width 0.3s ease;
        }

        .nav-links a:hover::after {
            width: 100%;
        }

        .auth-buttons {
            display: flex;
            gap: 15px;
        }

        .btn {
            padding: 10px 25px;
            border-radius: 30px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            border: none;
            font-size: 16px;
        }

        .btn-login {
            background: transparent;
            color: var(--light);
            border: 2px solid var(--secondary);
        }

        .btn-login:hover {
            background: var(--secondary);
            box-shadow: 0 0 15px var(--secondary);
        }

        .btn-register {
            background: var(--primary);
            color: var(--darker);
        }

        .btn-register:hover {
            background: transparent;
            color: var(--primary);
            border: 2px solid var(--primary);
            box-shadow: var(--glow);
        }

        /* Page Header */
        .page-header {
            padding: 160px 0 80px;
            text-align: center;
            background: radial-gradient(circle at top right, rgba(0, 136, 255, 0.2), transparent 40%),
                        radial-gradient(circle at bottom left, rgba(0, 255, 136, 0.2), transparent 40%);
        }

        .page-header h1 {
            font-family: 'Orbitron', sans-serif;
            font-size: 3.5rem;
            margin-bottom: 20px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-shadow: 0 0 30px rgba(0, 255, 136, 0.5);
        }

        .page-header p {
            font-size: 1.2rem;
            max-width: 700px;
            margin: 0 auto;
            color: var(--gray);
        }

        /* Community Stats */
        .community-stats {
            padding: 80px 0;
            background: rgba(5, 5, 16, 0.7);
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
        }

        .stat-card {
            background: var(--card-bg);
            border-radius: 15px;
            padding: 30px;
            text-align: center;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-10px);
            border: 1px solid var(--primary);
            box-shadow: var(--glow);
        }

        .stat-icon {
            width: 80px;
            height: 80px;
            background: rgba(0, 255, 136, 0.1);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 30px;
            color: var(--primary);
        }

        .stat-number {
            font-family: 'Orbitron', sans-serif;
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 10px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .stat-label {
            color: var(--gray);
            font-size: 1.1rem;
        }

        /* Featured Members */
        .featured-members {
            padding: 80px 0;
        }

        .section-title {
            text-align: center;
            margin-bottom: 50px;
        }

        .section-title h2 {
            font-family: 'Orbitron', sans-serif;
            font-size: 2.5rem;
            margin-bottom: 15px;
            color: var(--light);
        }

        .section-title p {
            color: var(--gray);
            max-width: 600px;
            margin: 0 auto;
        }

        .members-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 30px;
        }

        .member-card {
            background: var(--card-bg);
            border-radius: 15px;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
        }

        .member-card:hover {
            transform: translateY(-10px);
            border: 1px solid var(--primary);
            box-shadow: var(--glow);
        }

        .member-header {
            padding: 20px;
            text-align: center;
            background: rgba(0, 136, 255, 0.1);
        }

        .member-avatar {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            margin: 0 auto 15px;
            border: 3px solid var(--primary);
            overflow: hidden;
        }

        .member-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .member-name {
            font-size: 1.3rem;
            font-weight: 600;
            margin-bottom: 5px;
        }

        .member-location {
            color: var(--gray);
            font-size: 0.9rem;
        }

        .member-body {
            padding: 20px;
        }

        .member-skills {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 20px;
        }

        .skill-tag {
            background: rgba(0, 255, 136, 0.1);
            color: var(--primary);
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.8rem;
        }

        .member-stats {
            display: flex;
            justify-content: space-between;
            margin-bottom: 20px;
        }

        .stat {
            text-align: center;
        }

        .stat-value {
            font-weight: 600;
            font-size: 1.2rem;
        }

        .stat-label {
            font-size: 0.8rem;
            color: var(--gray);
        }

        .member-actions {
            display: flex;
            gap: 10px;
        }

        .btn-small {
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 0.9rem;
            flex: 1;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-view {
            background: transparent;
            color: var(--light);
            border: 1px solid var(--secondary);
        }

        .btn-view:hover {
            background: var(--secondary);
        }

        .btn-message {
            background: var(--primary);
            color: var(--darker);
            border: 1px solid var(--primary);
        }

        .btn-message:hover {
            background: transparent;
            color: var(--primary);
        }

        /* Recent Exchanges */
        .recent-exchanges {
            padding: 80px 0;
            background: rgba(5, 5, 16, 0.7);
        }

        .exchanges-list {
            display: grid;
            gap: 20px;
            max-width: 800px;
            margin: 0 auto;
        }

        .exchange-item {
            background: var(--card-bg);
            border-radius: 15px;
            padding: 20px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .exchange-item:hover {
            transform: translateX(10px);
            border: 1px solid var(--primary);
            box-shadow: var(--glow);
        }

        .exchange-icon {
            width: 60px;
            height: 60px;
            background: rgba(0, 255, 136, 0.1);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            color: var(--primary);
            flex-shrink: 0;
        }

        .exchange-details {
            flex: 1;
        }

        .exchange-users {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 10px;
        }

        .user-avatar {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            overflow: hidden;
        }

        .user-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .exchange-skills {
            font-size: 0.9rem;
            color: var(--gray);
        }

        .exchange-meta {
            display: flex;
            gap: 15px;
            font-size: 0.8rem;
            color: var(--gray);
        }

        /* Community Events */
        .community-events {
            padding: 80px 0;
        }

        .events-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 30px;
        }

        .event-card {
            background: var(--card-bg);
            border-radius: 15px;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
        }

        .event-card:hover {
            transform: translateY(-10px);
            border: 1px solid var(--primary);
            box-shadow: var(--glow);
        }

        .event-image {
            height: 180px;
            background: linear-gradient(135deg, var(--secondary), var(--primary));
            position: relative;
            overflow: hidden;
        }

        .event-date {
            position: absolute;
            top: 15px;
            left: 15px;
            background: var(--dark);
            padding: 10px;
            border-radius: 10px;
            text-align: center;
            line-height: 1.2;
        }

        .event-day {
            font-size: 1.5rem;
            font-weight: 700;
        }

        .event-month {
            font-size: 0.8rem;
            color: var(--gray);
        }

        .event-content {
            padding: 20px;
        }

        .event-title {
            font-size: 1.2rem;
            margin-bottom: 10px;
            color: var(--light);
        }

        .event-meta {
            display: flex;
            gap: 15px;
            margin-bottom: 15px;
            font-size: 0.9rem;
            color: var(--gray);
        }

        .event-meta i {
            margin-right: 5px;
            color: var(--primary);
        }

        .event-description {
            color: var(--gray);
            margin-bottom: 20px;
            font-size: 0.9rem;
        }

        .event-actions {
            display: flex;
            gap: 10px;
        }

        /* Testimonials */
        .testimonials {
            padding: 80px 0;
            background: rgba(5, 5, 16, 0.7);
        }

        .testimonials-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 30px;
        }

        .testimonial-card {
            background: var(--card-bg);
            border-radius: 15px;
            padding: 30px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
        }

        .testimonial-card:hover {
            transform: translateY(-10px);
            border: 1px solid var(--primary);
            box-shadow: var(--glow);
        }

        .testimonial-text {
            font-style: italic;
            margin-bottom: 20px;
            color: var(--light);
            position: relative;
        }

        .testimonial-text::before {
            content: '"';
            font-size: 3rem;
            color: var(--primary);
            position: absolute;
            top: -20px;
            left: -10px;
            opacity: 0.3;
        }

        .testimonial-author {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .author-avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            overflow: hidden;
        }

        .author-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .author-info h4 {
            font-size: 1.1rem;
            margin-bottom: 5px;
        }

        .author-info p {
            font-size: 0.9rem;
            color: var(--gray);
        }

        /* Join Community */
        .join-community {
            padding: 100px 0;
            text-align: center;
            background: radial-gradient(circle at center, rgba(0, 136, 255, 0.1), transparent 70%);
        }

        .join-community h2 {
            font-family: 'Orbitron', sans-serif;
            font-size: 2.5rem;
            margin-bottom: 20px;
            color: var(--light);
        }

        .join-community p {
            max-width: 600px;
            margin: 0 auto 30px;
            color: var(--gray);
            font-size: 1.1rem;
        }

        /* Footer */
        footer {
            background: var(--dark);
            padding: 60px 0 30px;
            border-top: 1px solid rgba(0, 255, 136, 0.2);
        }

        .footer-content {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 40px;
            margin-bottom: 40px;
        }

        .footer-column h3 {
            font-family: 'Orbitron', sans-serif;
            color: var(--primary);
            margin-bottom: 20px;
            font-size: 1.3rem;
        }

        .footer-links {
            list-style: none;
        }

        .footer-links li {
            margin-bottom: 10px;
        }

        .footer-links a {
            color: var(--gray);
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .footer-links a:hover {
            color: var(--primary);
        }

        .social-links {
            display: flex;
            gap: 15px;
            margin-top: 20px;
        }

        .social-links a {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.1);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--light);
            transition: all 0.3s ease;
        }

        .social-links a:hover {
            background: var(--primary);
            transform: translateY(-5px);
        }

        .copyright {
            text-align: center;
            padding-top: 30px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            color: var(--gray);
            font-size: 0.9rem;
        }

        /* Responsive Design */
        @media (max-width: 992px) {
            .page-header h1 {
                font-size: 2.5rem;
            }
            
            .exchange-item {
                flex-direction: column;
                text-align: center;
            }
        }

        @media (max-width: 768px) {
            .nav-links {
                display: none;
            }
            
            .members-grid,
            .events-grid,
            .testimonials-grid {
                grid-template-columns: 1fr;
            }
            
            .member-actions {
                flex-direction: column;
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
                <div class="nav-links">
                    <a href="index">Home</a>
                    <a href="exploreSkills">Explore Skills</a>
                    <a href="howitwork">How It Works</a>
                    <a href="community" class="active">Community</a>
                    <a href="about">About</a>
                </div>
            </nav>
        </div>
    </header>

    <!-- Page Header -->
    <section class="page-header">
        <div class="container">
            <h1>SkillSwap Community</h1>
            <p>Connect with thousands of skill enthusiasts, share knowledge, and grow together in our vibrant community.</p>
        </div>
    </section>

    <!-- Community Stats -->
    <section class="community-stats">
        <div class="container">
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="fas fa-users"></i>
                    </div>
                    <div class="stat-number">12,587</div>
                    <div class="stat-label">Active Members</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="fas fa-handshake"></i>
                    </div>
                    <div class="stat-number">34,209</div>
                    <div class="stat-label">Successful Exchanges</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="fas fa-graduation-cap"></i>
                    </div>
                    <div class="stat-number">287</div>
                    <div class="stat-label">Skill Categories</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="fas fa-star"></i>
                    </div>
                    <div class="stat-number">4.8/5</div>
                    <div class="stat-label">Average Rating</div>
                </div>
            </div>
        </div>
    </section>

    <!-- Featured Members -->
    <section class="featured-members">
        <div class="container">
            <div class="section-title">
                <h2>Featured Community Members</h2>
                <p>Meet some of our most active and highly-rated skill exchangers</p>
            </div>
            <div class="members-grid">
                <div class="member-card">
                    <div class="member-header">
                        <div class="member-avatar">
                            <img src="https://images.unsplash.com/photo-1494790108755-2616b612b786?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Sarah Johnson">
                        </div>
                        <div class="member-name">Sarah Johnson</div>
                        <div class="member-location">New York, USA</div>
                    </div>
                    <div class="member-body">
                        <div class="member-skills">
                            <span class="skill-tag">Graphic Design</span>
                            <span class="skill-tag">Photography</span>
                            <span class="skill-tag">Spanish</span>
                        </div>
                        <div class="member-stats">
                            <div class="stat">
                                <div class="stat-value">47</div>
                                <div class="stat-label">Exchanges</div>
                            </div>
                            <div class="stat">
                                <div class="stat-value">4.9</div>
                                <div class="stat-label">Rating</div>
                            </div>
                            <div class="stat">
                                <div class="stat-value">320</div>
                                <div class="stat-label">Credits</div>
                            </div>
                        </div>
                        <div class="member-actions">
                            <div class="btn-small btn-view">View Profile</div>
                            <div class="btn-small btn-message">Message</div>
                        </div>
                    </div>
                </div>
                
                <div class="member-card">
                    <div class="member-header">
                        <div class="member-avatar">
                            <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Marcus Chen">
                        </div>
                        <div class="member-name">Marcus Chen</div>
                        <div class="member-location">San Francisco, USA</div>
                    </div>
                    <div class="member-body">
                        <div class="member-skills">
                            <span class="skill-tag">Web Development</span>
                            <span class="skill-tag">Guitar</span>
                            <span class="skill-tag">Cooking</span>
                        </div>
                        <div class="member-stats">
                            <div class="stat">
                                <div class="stat-value">32</div>
                                <div class="stat-label">Exchanges</div>
                            </div>
                            <div class="stat">
                                <div class="stat-value">4.8</div>
                                <div class="stat-label">Rating</div>
                            </div>
                            <div class="stat">
                                <div class="stat-value">275</div>
                                <div class="stat-label">Credits</div>
                            </div>
                        </div>
                        <div class="member-actions">
                            <div class="btn-small btn-view">View Profile</div>
                            <div class="btn-small btn-message">Message</div>
                        </div>
                    </div>
                </div>
                
                <div class="member-card">
                    <div class="member-header">
                        <div class="member-avatar">
                            <img src="https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Elena Rodriguez">
                        </div>
                        <div class="member-name">Elena Rodriguez</div>
                        <div class="member-location">Madrid, Spain</div>
                    </div>
                    <div class="member-body">
                        <div class="member-skills">
                            <span class="skill-tag">Yoga</span>
                            <span class="skill-tag">Nutrition</span>
                            <span class="skill-tag">French</span>
                        </div>
                        <div class="member-stats">
                            <div class="stat">
                                <div class="stat-value">56</div>
                                <div class="stat-label">Exchanges</div>
                            </div>
                            <div class="stat">
                                <div class="stat-value">5.0</div>
                                <div class="stat-label">Rating</div>
                            </div>
                            <div class="stat">
                                <div class="stat-value">410</div>
                                <div class="stat-label">Credits</div>
                            </div>
                        </div>
                        <div class="member-actions">
                            <div class="btn-small btn-view">View Profile</div>
                            <div class="btn-small btn-message">Message</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Recent Exchanges -->
    <section class="recent-exchanges">
        <div class="container">
            <div class="section-title">
                <h2>Recent Skill Exchanges</h2>
                <p>See what skills our community members are swapping right now</p>
            </div>
            <div class="exchanges-list">
                <div class="exchange-item">
                    <div class="exchange-icon">
                        <i class="fas fa-code"></i>
                    </div>
                    <div class="exchange-details">
                        <div class="exchange-users">
                            <div class="user-avatar">
                                <img src="https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="User">
                            </div>
                            <span>Alex traded <strong>Web Development</strong> with</span>
                            <div class="user-avatar">
                                <img src="https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="User">
                            </div>
                            <span>Jamie for <strong>Graphic Design</strong></span>
                        </div>
                        <div class="exchange-meta">
                            <span><i class="far fa-clock"></i> 2 hours ago</span>
                            <span><i class="fas fa-star"></i> Both rated 5 stars</span>
                        </div>
                    </div>
                </div>
                
                <div class="exchange-item">
                    <div class="exchange-icon">
                        <i class="fas fa-utensils"></i>
                    </div>
                    <div class="exchange-details">
                        <div class="exchange-users">
                            <div class="user-avatar">
                                <img src="https://images.unsplash.com/photo-1544005313-94ddf0286df2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="User">
                            </div>
                            <span>Maria traded <strong>Italian Cooking</strong> with</span>
                            <div class="user-avatar">
                                <img src="https://images.unsplash.com/photo-1500648767791-00dcc994a43e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="User">
                            </div>
                            <span>David for <strong>Guitar Lessons</strong></span>
                        </div>
                        <div class="exchange-meta">
                            <span><i class="far fa-clock"></i> 5 hours ago</span>
                            <span><i class="fas fa-star"></i> Both rated 4 stars</span>
                        </div>
                    </div>
                </div>
                
                <div class="exchange-item">
                    <div class="exchange-icon">
                        <i class="fas fa-language"></i>
                    </div>
                    <div class="exchange-details">
                        <div class="exchange-users">
                            <div class="user-avatar">
                                <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="User">
                            </div>
                            <span>Carlos traded <strong>Spanish Lessons</strong> with</span>
                            <div class="user-avatar">
                                <img src="https://images.unsplash.com/photo-1489424731084-a5d8b219a5bb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="User">
                            </div>
                            <span>Sophie for <strong>Yoga Instruction</strong></span>
                        </div>
                        <div class="exchange-meta">
                            <span><i class="far fa-clock"></i> 1 day ago</span>
                            <span><i class="fas fa-star"></i> Both rated 5 stars</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Community Events -->
    <section class="community-events">
        <div class="container">
            <div class="section-title">
                <h2>Community Events & Workshops</h2>
                <p>Join our upcoming events to connect with fellow skill enthusiasts</p>
            </div>
            <div class="events-grid">
                <div class="event-card">
                    <div class="event-image">
                        <div class="event-date">
                            <div class="event-day">15</div>
                            <div class="event-month">OCT</div>
                        </div>
                    </div>
                    <div class="event-content">
                        <h3 class="event-title">SkillSwap Monthly Meetup</h3>
                        <div class="event-meta">
                            <span><i class="far fa-calendar"></i> Oct 15, 2023</span>
                            <span><i class="fas fa-map-marker-alt"></i> Community Center</span>
                        </div>
                        <p class="event-description">Join us for our monthly community meetup where skill enthusiasts share experiences and network.</p>
                        <div class="event-actions">
                            <div class="btn-small btn-view">Learn More</div>
                            <div class="btn-small btn-message">RSVP (42)</div>
                        </div>
                    </div>
                </div>
                
                <div class="event-card">
                    <div class="event-image">
                        <div class="event-date">
                            <div class="event-day">22</div>
                            <div class="event-month">OCT</div>
                        </div>
                    </div>
                    <div class="event-content">
                        <h3 class="event-title">Digital Skills Workshop</h3>
                        <div class="event-meta">
                            <span><i class="far fa-calendar"></i> Oct 22, 2023</span>
                            <span><i class="fas fa-map-marker-alt"></i> Online Event</span>
                        </div>
                        <p class="event-description">Learn essential digital skills from community experts in this interactive online workshop.</p>
                        <div class="event-actions">
                            <div class="btn-small btn-view">Learn More</div>
                            <div class="btn-small btn-message">RSVP (67)</div>
                        </div>
                    </div>
                </div>
                
                <div class="event-card">
                    <div class="event-image">
                        <div class="event-date">
                            <div class="event-day">05</div>
                            <div class="event-month">NOV</div>
                        </div>
                    </div>
                    <div class="event-content">
                        <h3 class="event-title">Creative Arts Exchange Fair</h3>
                        <div class="event-meta">
                            <span><i class="far fa-calendar"></i> Nov 5, 2023</span>
                            <span><i class="fas fa-map-marker-alt"></i> Art Gallery</span>
                        </div>
                        <p class="event-description">Showcase your creative talents and connect with other artists and creators in our community.</p>
                        <div class="event-actions">
                            <div class="btn-small btn-view">Learn More</div>
                            <div class="btn-small btn-message">RSVP (28)</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Testimonials -->
    <section class="testimonials">
        <div class="container">
            <div class="section-title">
                <h2>What Our Community Says</h2>
                <p>Hear from members who have transformed their skills through exchanges</p>
            </div>
            <div class="testimonials-grid">
                <div class="testimonial-card">
                    <div class="testimonial-text">
                        SkillSwap has completely changed how I learn new things. I've gained three new skills in just two months while teaching others what I know best.
                    </div>
                    <div class="testimonial-author">
                        <div class="author-avatar">
                            <img src="https://images.unsplash.com/photo-1494790108755-2616b612b786?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Sarah Johnson">
                        </div>
                        <div class="author-info">
                            <h4>Sarah Johnson</h4>
                            <p>Graphic Designer, 47 exchanges</p>
                        </div>
                    </div>
                </div>
                
                <div class="testimonial-card">
                    <div class="testimonial-text">
                        The credit system is brilliant! I earned enough credits teaching web development to learn guitar without offering anything in return.
                    </div>
                    <div class="testimonial-author">
                        <div class="author-avatar">
                            <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Marcus Chen">
                        </div>
                        <div class="author-info">
                            <h4>Marcus Chen</h4>
                            <p>Web Developer, 32 exchanges</p>
                        </div>
                    </div>
                </div>
                
                <div class="testimonial-card">
                    <div class="testimonial-text">
                        I've met incredible people through SkillSwap. The community is supportive, and everyone is genuinely interested in helping each other grow.
                    </div>
                    <div class="testimonial-author">
                        <div class="author-avatar">
                            <img src="https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Elena Rodriguez">
                        </div>
                        <div class="author-info">
                            <h4>Elena Rodriguez</h4>
                            <p>Yoga Instructor, 56 exchanges</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Join Community -->
    <section class="join-community">
        <div class="container">
            <h2>Join Our Thriving Community</h2>
            <p>Become part of a network of skill enthusiasts who believe in the power of knowledge sharing</p>
            <button onclick="window.location.href='registration'" class="btn btn-register">
			    Join Skill Swap Today
			</button>  
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="footer-content">
                <div class="footer-column">
                    <h3>SkillSwap</h3>
                    <p>The modern platform for skill exchange and community building.</p>
                    <div class="social-links">
                        <a href="#"><i class="fab fa-facebook-f"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                        <a href="#"><i class="fab fa-linkedin-in"></i></a>
                    </div>
                </div>
                <div class="footer-column">
                    <h3>Quick Links</h3>
                    <ul class="footer-links">
                        <li><a href="index">Home</a></li>
                        <li><a href="exploreSkills">Browse Skills</a></li>
                        <li><a href="howitwork">How It Works</a></li>
                        <li><a href="community">Community</a></li>
                    </ul>
                </div>
                <div class="footer-column">
                    <h3>Community</h3>
                    <ul class="footer-links">
                        <li><a href="#">Events</a></li>
                        <li><a href="#">Blog</a></li>
                        <li><a href="#">Forum</a></li>
                        <li><a href="#">Guidelines</a></li>
                    </ul>
                </div>
                <div class="footer-column">
                    <h3>Support</h3>
                    <ul class="footer-links">
                        <li><a href="#">Help Center</a></li>
                        <li><a href="#">Contact Us</a></li>
                        <li><a href="#">Privacy Policy</a></li>
                        <li><a href="#">Terms of Service</a></li>
                    </ul>
                </div>
            </div>
            <div class="copyright">
                <p>&copy; 2025 SkillSwap. All rights reserved. | Designed for Community Skill Exchange</p>
            </div>
        </div>
    </footer>

    <script>
        // Animation on scroll
        document.addEventListener('DOMContentLoaded', function() {
            const observerOptions = {
                threshold: 0.1,
                rootMargin: '0px 0px -50px 0px'
            };

            const observer = new IntersectionObserver(function(entries) {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.opacity = 1;
                        entry.target.style.transform = 'translateY(0)';
                    }
                });
            }, observerOptions);

            // Animate stat cards
            const statCards = document.querySelectorAll('.stat-card');
            statCards.forEach(card => {
                card.style.opacity = 0;
                card.style.transform = 'translateY(30px)';
                card.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                observer.observe(card);
            });

            // Animate member cards
            const memberCards = document.querySelectorAll('.member-card');
            memberCards.forEach(card => {
                card.style.opacity = 0;
                card.style.transform = 'translateY(30px)';
                card.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                observer.observe(card);
            });

            // Animate exchange items
            const exchangeItems = document.querySelectorAll('.exchange-item');
            exchangeItems.forEach(item => {
                item.style.opacity = 0;
                item.style.transform = 'translateX(-30px)';
                item.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                observer.observe(item);
            });

            // Animate event cards
            const eventCards = document.querySelectorAll('.event-card');
            eventCards.forEach(card => {
                card.style.opacity = 0;
                card.style.transform = 'translateY(30px)';
                card.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                observer.observe(card);
            });

            // Animate testimonial cards
            const testimonialCards = document.querySelectorAll('.testimonial-card');
            testimonialCards.forEach(card => {
                card.style.opacity = 0;
                card.style.transform = 'translateY(30px)';
                card.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                observer.observe(card);
            });

            // Button hover effects
            const buttons = document.querySelectorAll('.btn');
            buttons.forEach(button => {
                button.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-3px)';
                });
                
                button.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0)';
                });
            });
        });
    </script>
</body>
</html>