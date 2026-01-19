<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us | SkillSwap - Our Story & Mission</title>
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

        /* Mission Section */
        .mission-section {
            padding: 80px 0;
        }

        .mission-content {
            display: flex;
            align-items: center;
            gap: 50px;
        }

        .mission-text {
            flex: 1;
        }

        .mission-text h2 {
            font-family: 'Orbitron', sans-serif;
            font-size: 2.5rem;
            margin-bottom: 20px;
            color: var(--light);
        }

        .mission-text p {
            color: var(--gray);
            margin-bottom: 30px;
            font-size: 1.1rem;
        }

        .mission-visual {
            flex: 1;
            display: flex;
            justify-content: center;
            position: relative;
        }

        .mission-graphic {
            width: 400px;
            height: 400px;
            position: relative;
        }

        .graphic-circle {
            position: absolute;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            animation: float 6s ease-in-out infinite;
        }

        .circle-1 {
            width: 200px;
            height: 200px;
            top: 0;
            left: 0;
            background: rgba(0, 255, 136, 0.1);
            border: 2px solid var(--primary);
            animation-delay: 0s;
        }

        .circle-2 {
            width: 150px;
            height: 150px;
            top: 50px;
            right: 0;
            background: rgba(0, 136, 255, 0.1);
            border: 2px solid var(--secondary);
            animation-delay: 2s;
        }

        .circle-3 {
            width: 100px;
            height: 100px;
            bottom: 0;
            left: 100px;
            background: rgba(255, 0, 136, 0.1);
            border: 2px solid var(--accent);
            animation-delay: 4s;
        }

        .circle-text {
            text-align: center;
            font-weight: 600;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-20px); }
        }

        /* Story Section */
        .story-section {
            padding: 80px 0;
            background: rgba(5, 5, 16, 0.7);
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

        .timeline {
            position: relative;
            max-width: 1000px;
            margin: 0 auto;
        }

        .timeline::before {
            content: '';
            position: absolute;
            top: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 4px;
            height: 100%;
            background: linear-gradient(to bottom, var(--primary), var(--secondary));
            border-radius: 10px;
        }

        .timeline-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 80px;
            position: relative;
        }

        .timeline-item:nth-child(even) {
            flex-direction: row-reverse;
        }

        .timeline-content {
            width: 45%;
            padding: 30px;
            background: var(--card-bg);
            border-radius: 15px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
        }

        .timeline-content:hover {
            transform: translateY(-5px);
            border: 1px solid var(--primary);
            box-shadow: var(--glow);
        }

        .timeline-year {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 100px;
            height: 100px;
            background: var(--dark);
            border: 3px solid var(--primary);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            font-weight: bold;
            color: var(--primary);
            box-shadow: var(--glow);
            z-index: 2;
        }

        .timeline-content h3 {
            font-size: 1.5rem;
            margin-bottom: 15px;
            color: var(--light);
        }

        .timeline-content p {
            color: var(--gray);
        }

        /* Team Section */
        .team-section {
            padding: 80px 0;
        }

        .team-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 30px;
        }

        .team-card {
            background: var(--card-bg);
            border-radius: 15px;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
            text-align: center;
        }

        .team-card:hover {
            transform: translateY(-10px);
            border: 1px solid var(--primary);
            box-shadow: var(--glow);
        }

        .team-image {
            height: 250px;
            background: linear-gradient(135deg, var(--secondary), var(--primary));
            position: relative;
            overflow: hidden;
        }

        .team-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .team-info {
            padding: 25px;
        }

        .team-name {
            font-size: 1.3rem;
            font-weight: 600;
            margin-bottom: 5px;
            color: var(--light);
        }

        .team-role {
            color: var(--primary);
            margin-bottom: 15px;
            font-size: 1rem;
        }

        .team-bio {
            color: var(--gray);
            font-size: 0.9rem;
            margin-bottom: 20px;
        }

        .team-social {
            display: flex;
            justify-content: center;
            gap: 15px;
        }

        .team-social a {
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

        .team-social a:hover {
            background: var(--primary);
            transform: translateY(-3px);
        }

        /* Values Section */
        .values-section {
            padding: 80px 0;
            background: rgba(5, 5, 16, 0.7);
        }

        .values-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
        }

        .value-card {
            background: var(--card-bg);
            border-radius: 15px;
            padding: 30px;
            text-align: center;
            transition: all 0.3s ease;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }

        .value-card:hover {
            transform: translateY(-10px);
            border: 1px solid var(--primary);
            box-shadow: var(--glow);
        }

        .value-icon {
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

        .value-card h3 {
            font-size: 1.5rem;
            margin-bottom: 15px;
            color: var(--light);
        }

        .value-card p {
            color: var(--gray);
        }

        /* Stats Section */
        .stats-section {
            padding: 80px 0;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 30px;
        }

        .stat-item {
            text-align: center;
            padding: 30px;
        }

        .stat-icon {
            font-size: 40px;
            margin-bottom: 15px;
            color: var(--primary);
        }

        .stat-number {
            font-family: 'Orbitron', sans-serif;
            font-size: 3rem;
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

        /* CTA Section */
        .cta {
            padding: 100px 0;
            text-align: center;
            background: radial-gradient(circle at center, rgba(0, 136, 255, 0.1), transparent 70%);
        }

        .cta h2 {
            font-family: 'Orbitron', sans-serif;
            font-size: 2.5rem;
            margin-bottom: 20px;
            color: var(--light);
        }

        .cta p {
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
            .mission-content {
                flex-direction: column;
                text-align: center;
            }
            
            .timeline::before {
                left: 30px;
            }
            
            .timeline-item {
                flex-direction: row !important;
                justify-content: flex-start;
                padding-left: 80px;
            }
            
            .timeline-content {
                width: 100%;
            }
            
            .timeline-year {
                left: 30px;
            }
        }

        @media (max-width: 768px) {
            .nav-links {
                display: none;
            }
            
            .page-header h1 {
                font-size: 2.5rem;
            }
            
            .team-grid {
                grid-template-columns: 1fr;
            }
            
            .values-grid {
                grid-template-columns: 1fr;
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
                    <a href="exploreSkills">Browse Skills</a>
                    <a href="howitwork">How It Works</a>
                    <a href="community">Community</a>
                    <a href="about" class="active">About</a>
                </div>
                <div class="auth-buttons">
                    <button onclick="window.location.href='login'" class="btn btn-login">Login</button>
                    <button onclick="window.location.href='registration'" class="btn btn-register">Join Now</button>
                </div>
            </nav>
        </div>
    </header>

    <!-- Page Header -->
    <section class="page-header">
        <div class="container">
            <h1>About SkillSwap</h1>
            <p>Discover the story behind our mission to revolutionize skill sharing and community building through technology.</p>
        </div>
    </section>

    <!-- Mission Section -->
    <section class="mission-section">
        <div class="container">
            <div class="mission-content">
                <div class="mission-text">
                    <h2>Our Mission</h2>
                    <p>SkillSwap was founded on a simple yet powerful idea: everyone has valuable skills to share, and everyone has something they want to learn. In a world where traditional education systems often fall short, we believe in the power of peer-to-peer knowledge exchange.</p>
                    <p>Our platform connects people from all walks of life, creating a global community where skills are currency and learning is accessible to all. We're building a future where knowledge flows freely, breaking down barriers to education and fostering genuine human connections.</p>
                    <button onclick="window.location.href='registration'" class="btn btn-register">Join Our Mission</button>
                </div>
                <div class="mission-visual">
                    <div class="mission-graphic">
                        <div class="graphic-circle circle-1">
                            <div class="circle-text">Share<br>Skills</div>
                        </div>
                        <div class="graphic-circle circle-2">
                            <div class="circle-text">Learn<br>Together</div>
                        </div>
                        <div class="graphic-circle circle-3">
                            <div class="circle-text">Build<br>Community</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Story Section -->
    <section class="story-section">
        <div class="container">
            <div class="section-title">
                <h2>Our Story</h2>
                <p>From a simple idea to a thriving community of skill enthusiasts</p>
            </div>
            <div class="timeline">
                <div class="timeline-item">
                    <div class="timeline-content">
                        <h3>The Beginning</h3>
                        <p>SkillSwap started as a university project between three friends who realized the untapped potential of skill sharing in their community. What began as a small campus initiative quickly gained traction.</p>
                    </div>
                    <div class="timeline-year">2018</div>
                    <div class="timeline-content">
                        <h3>First 1000 Members</h3>
                        <p>Within six months of our official launch, we reached our first 1000 active members. The community was growing organically through word-of-mouth and genuine enthusiasm for skill sharing.</p>
                    </div>
                </div>
                <div class="timeline-item">
                    <div class="timeline-content">
                        <h3>Credit System Implementation</h3>
                        <p>We introduced our innovative credit system, allowing users to earn credits by teaching and spend them on learning. This created a fair and sustainable economy for skill exchange.</p>
                    </div>
                    <div class="timeline-year">2019</div>
                    <div class="timeline-content">
                        <h3>Platform Expansion</h3>
                        <p>Expanded beyond our initial location to become a global platform. Added new features including video calling, skill verification, and advanced matching algorithms.</p>
                    </div>
                </div>
                <div class="timeline-item">
                    <div class="timeline-content">
                        <h3>Mobile App Launch</h3>
                        <p>Launched our mobile application, making skill swapping accessible anytime, anywhere. The app featured enhanced UI/UX and offline capabilities for better user experience.</p>
                    </div>
                    <div class="timeline-year">2021</div>
                    <div class="timeline-content">
                        <h3>Community Milestone</h3>
                        <p>Reached 50,000 successful skill exchanges and 10,000 active community members. Featured in several tech publications for our innovative approach to peer learning.</p>
                    </div>
                </div>
                <div class="timeline-item">
                    <div class="timeline-content">
                        <h3>AI Matching System</h3>
                        <p>Implemented AI-powered skill matching to connect users with the most compatible exchange partners based on skills, interests, and learning styles.</p>
                    </div>
                    <div class="timeline-year">2023</div>
                    <div class="timeline-content">
                        <h3>Global Recognition</h3>
                        <p>Received the "Innovation in Education" award and expanded to over 50 countries. Continued to refine our platform based on community feedback and technological advancements.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Team Section -->
    <section class="team-section">
        <div class="container">
            <div class="section-title">
                <h2>Meet Our Team</h2>
                <p>The passionate individuals behind SkillSwap's success</p>
            </div>
            <div class="team-grid">
                <div class="team-card">
                    <div class="team-image">
                        <img src="https://images.unsplash.com/photo-1560250097-0b93528c311a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Alex Johnson">
                    </div>
                    <div class="team-info">
                        <div class="team-name">Alex Johnson</div>
                        <div class="team-role">CEO & Co-Founder</div>
                        <p class="team-bio">Alex envisioned SkillSwap during his computer science studies. He leads our strategic direction and product development.</p>
                        <div class="team-social">
                            <a href="#"><i class="fab fa-linkedin-in"></i></a>
                            <a href="#"><i class="fab fa-twitter"></i></a>
                            <a href="#"><i class="fas fa-envelope"></i></a>
                        </div>
                    </div>
                </div>
                <div class="team-card">
                    <div class="team-image">
                        <img src="https://images.unsplash.com/photo-1580489944761-15a19d654956?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Sarah Chen">
                    </div>
                    <div class="team-info">
                        <div class="team-name">Sarah Chen</div>
                        <div class="team-role">CTO & Co-Founder</div>
                        <p class="team-bio">Sarah oversees our technical architecture and leads the engineering team in creating seamless user experiences.</p>
                        <div class="team-social">
                            <a href="#"><i class="fab fa-linkedin-in"></i></a>
                            <a href="#"><i class="fab fa-twitter"></i></a>
                            <a href="#"><i class="fas fa-envelope"></i></a>
                        </div>
                    </div>
                </div>
                <div class="team-card">
                    <div class="team-image">
                        <img src="https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Marcus Rodriguez">
                    </div>
                    <div class="team-info">
                        <div class="team-name">Marcus Rodriguez</div>
                        <div class="team-role">Head of Community</div>
                        <p class="team-bio">Marcus ensures our community remains vibrant, supportive, and inclusive for all members across the globe.</p>
                        <div class="team-social">
                            <a href="#"><i class="fab fa-linkedin-in"></i></a>
                            <a href="#"><i class="fab fa-twitter"></i></a>
                            <a href="#"><i class="fas fa-envelope"></i></a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Values Section -->
    <section class="values-section">
        <div class="container">
            <div class="section-title">
                <h2>Our Values</h2>
                <p>The principles that guide everything we do at SkillSwap</p>
            </div>
            <div class="values-grid">
                <div class="value-card">
                    <div class="value-icon">
                        <i class="fas fa-users"></i>
                    </div>
                    <h3>Community First</h3>
                    <p>We believe that strong communities are built on trust, respect, and mutual support. Every decision we make prioritizes the well-being of our community.</p>
                </div>
                <div class="value-card">
                    <div class="value-icon">
                        <i class="fas fa-graduation-cap"></i>
                    </div>
                    <h3>Accessible Learning</h3>
                    <p>Education should be available to everyone, regardless of background or financial means. We're breaking down barriers to knowledge sharing.</p>
                </div>
                <div class="value-card">
                    <div class="value-icon">
                        <i class="fas fa-shield-alt"></i>
                    </div>
                    <h3>Trust & Safety</h3>
                    <p>We maintain a secure environment where members can exchange skills confidently. Our verification and rating systems ensure accountability.</p>
                </div>
                <div class="value-card">
                    <div class="value-icon">
                        <i class="fas fa-sync-alt"></i>
                    </div>
                    <h3>Sustainable Exchange</h3>
                    <p>Our credit system creates a circular economy where teaching is as valuable as learning, ensuring long-term sustainability.</p>
                </div>
                <div class="value-card">
                    <div class="value-icon">
                        <i class="fas fa-rocket"></i>
                    </div>
                    <h3>Innovation</h3>
                    <p>We continuously evolve our platform with cutting-edge technology to enhance the skill exchange experience for our community.</p>
                </div>
                <div class="value-card">
                    <div class="value-icon">
                        <i class="fas fa-globe"></i>
                    </div>
                    <h3>Global Perspective</h3>
                    <p>We celebrate diversity and believe that cross-cultural exchanges enrich learning experiences for everyone involved.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Stats Section -->
    <section class="stats-section">
        <div class="container">
            <div class="section-title">
                <h2>By The Numbers</h2>
                <p>Our impact in the world of skill sharing</p>
            </div>
            <div class="stats-grid">
                <div class="stat-item">
                    <div class="stat-icon">
                        <i class="fas fa-users"></i>
                    </div>
                    <div class="stat-number">25K+</div>
                    <div class="stat-label">Active Members</div>
                </div>
                <div class="stat-item">
                    <div class="stat-icon">
                        <i class="fas fa-handshake"></i>
                    </div>
                    <div class="stat-number">75K+</div>
                    <div class="stat-label">Skill Exchanges</div>
                </div>
                <div class="stat-item">
                    <div class="stat-icon">
                        <i class="fas fa-globe-americas"></i>
                    </div>
                    <div class="stat-number">50+</div>
                    <div class="stat-label">Countries</div>
                </div>
                <div class="stat-item">
                    <div class="stat-icon">
                        <i class="fas fa-star"></i>
                    </div>
                    <div class="stat-number">4.8/5</div>
                    <div class="stat-label">Average Rating</div>
                </div>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="cta">
        <div class="container">
            <h2>Join Our Growing Community</h2>
            <p>Become part of the movement that's changing how people learn and share skills worldwide.</p>
            <button onclick="window.location.href='registration'" class="btn btn-register">Join SkillSwap Today</button>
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

            // Animate timeline items
            const timelineItems = document.querySelectorAll('.timeline-content');
            timelineItems.forEach(item => {
                item.style.opacity = 0;
                item.style.transform = 'translateX(30px)';
                item.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                observer.observe(item);
            });

            // Animate team cards
            const teamCards = document.querySelectorAll('.team-card');
            teamCards.forEach((card, index) => {
                card.style.opacity = 0;
                card.style.transform = 'translateY(30px)';
                card.style.transition = `opacity 0.5s ease, transform 0.5s ease ${index * 0.2}s`;
                observer.observe(card);
            });

            // Animate value cards
            const valueCards = document.querySelectorAll('.value-card');
            valueCards.forEach((card, index) => {
                card.style.opacity = 0;
                card.style.transform = 'translateY(30px)';
                card.style.transition = `opacity 0.5s ease, transform 0.5s ease ${index * 0.1}s`;
                observer.observe(card);
            });

            // Animate stat items
            const statItems = document.querySelectorAll('.stat-item');
            statItems.forEach((item, index) => {
                item.style.opacity = 0;
                item.style.transform = 'translateY(30px)';
                item.style.transition = `opacity 0.5s ease, transform 0.5s ease ${index * 0.2}s`;
                observer.observe(item);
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

            // Team card interaction
            const teamCardsAll = document.querySelectorAll('.team-card');
            teamCardsAll.forEach(card => {
                card.addEventListener('mouseenter', function() {
                    this.querySelector('.team-social').style.transform = 'translateY(0)';
                    this.querySelector('.team-social').style.opacity = '1';
                });
                
                card.addEventListener('mouseleave', function() {
                    this.querySelector('.team-social').style.transform = 'translateY(10px)';
                    this.querySelector('.team-social').style.opacity = '0.8';
                });
            });

            // Initialize team social icons
            teamCardsAll.forEach(card => {
                const social = card.querySelector('.team-social');
                social.style.transform = 'translateY(10px)';
                social.style.opacity = '0.8';
                social.style.transition = 'all 0.3s ease';
            });
        });
    </script>
</body>
</html>