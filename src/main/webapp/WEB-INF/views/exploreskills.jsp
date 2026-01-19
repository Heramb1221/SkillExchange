<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Browse Skills | SkillSwap - Find Skills to Exchange</title>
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
            padding: 160px 0 60px;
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

        /* Search and Filter Section */
        .search-filter {
            padding: 40px 0;
            background: rgba(5, 5, 16, 0.7);
        }

        .search-container {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
        }

        .search-box {
            flex: 1;
            position: relative;
        }

        .search-input {
            width: 100%;
            padding: 15px 20px 15px 50px;
            background: var(--card-bg);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 30px;
            color: var(--light);
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .search-input:focus {
            outline: none;
            border: 1px solid var(--primary);
            box-shadow: var(--glow);
        }

        .search-icon {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gray);
        }

        .filter-toggle {
            background: var(--card-bg);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 30px;
            padding: 15px 25px;
            color: var(--light);
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .filter-toggle:hover {
            border: 1px solid var(--primary);
            box-shadow: var(--glow);
        }

        .filters-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            max-height: 0;
            overflow: hidden;
            transition: max-height 0.5s ease;
        }

        .filters-container.active {
            max-height: 200px;
            margin-top: 20px;
        }

        .filter-group {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .filter-label {
            font-size: 0.9rem;
            color: var(--gray);
            margin-bottom: 5px;
        }

        .filter-select {
            padding: 12px 15px;
            background: var(--card-bg);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 10px;
            color: var(--light);
            font-size: 0.9rem;
            transition: all 0.3s ease;
        }

        .filter-select:focus {
            outline: none;
            border: 1px solid var(--primary);
            box-shadow: var(--glow);
        }

        /* Skills Grid */
        .skills-section {
            padding: 60px 0;
        }

        .section-title {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .section-title h2 {
            font-family: 'Orbitron', sans-serif;
            font-size: 2rem;
            color: var(--light);
        }

        .sort-options {
            display: flex;
            gap: 15px;
            align-items: center;
        }

        .sort-label {
            font-size: 0.9rem;
            color: var(--gray);
        }

        .sort-select {
            padding: 8px 15px;
            background: var(--card-bg);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            color: var(--light);
            font-size: 0.9rem;
            transition: all 0.3s ease;
        }

        .sort-select:focus {
            outline: none;
            border: 1px solid var(--primary);
            box-shadow: var(--glow);
        }

        .skills-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 30px;
        }

        .skill-card {
            background: var(--card-bg);
            border-radius: 15px;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
            position: relative;
        }

        .skill-card:hover {
            transform: translateY(-10px);
            border: 1px solid var(--primary);
            box-shadow: var(--glow);
        }

        .skill-header {
            padding: 20px;
            display: flex;
            align-items: center;
            gap: 15px;
            background: rgba(0, 136, 255, 0.1);
        }

        .skill-icon {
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

        .skill-info h3 {
            font-size: 1.3rem;
            margin-bottom: 5px;
            color: var(--light);
        }

        .skill-category {
            font-size: 0.9rem;
            color: var(--gray);
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .skill-body {
            padding: 20px;
        }

        .skill-description {
            color: var(--gray);
            margin-bottom: 20px;
            font-size: 0.9rem;
            line-height: 1.5;
        }

        .skill-meta {
            display: flex;
            justify-content: space-between;
            margin-bottom: 20px;
            font-size: 0.8rem;
            color: var(--gray);
        }

        .skill-meta span {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .skill-user {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 20px;
            padding: 10px;
            background: rgba(255, 255, 255, 0.05);
            border-radius: 10px;
        }

        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            overflow: hidden;
        }

        .user-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .user-info h4 {
            font-size: 0.9rem;
            margin-bottom: 3px;
        }

        .user-info p {
            font-size: 0.8rem;
            color: var(--gray);
        }

        .user-rating {
            display: flex;
            align-items: center;
            gap: 5px;
            margin-left: auto;
        }

        .rating-stars {
            color: var(--primary);
        }

        .rating-value {
            font-size: 0.8rem;
            color: var(--gray);
        }

        .skill-actions {
            display: flex;
            gap: 10px;
        }

        .btn-skill {
            padding: 10px 15px;
            border-radius: 20px;
            font-size: 0.9rem;
            flex: 1;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            border: none;
        }

        .btn-offer {
            background: transparent;
            color: var(--light);
            border: 1px solid var(--secondary);
        }

        .btn-offer:hover {
            background: var(--secondary);
        }

        .btn-details {
            background: var(--primary);
            color: var(--darker);
            border: 1px solid var(--primary);
        }

        .btn-details:hover {
            background: transparent;
            color: var(--primary);
        }

        .online-indicator {
            position: absolute;
            top: 15px;
            right: 15px;
            width: 12px;
            height: 12px;
            background: var(--primary);
            border-radius: 50%;
            box-shadow: 0 0 10px var(--primary);
        }

        /* Categories Section */
        .categories-section {
            padding: 80px 0;
            background: rgba(5, 5, 16, 0.7);
        }

        .categories-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
            gap: 20px;
        }

        .category-card {
            background: var(--card-bg);
            border-radius: 15px;
            padding: 30px 20px;
            text-align: center;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .category-card:hover {
            transform: translateY(-5px);
            border: 1px solid var(--primary);
            box-shadow: var(--glow);
        }

        .category-icon {
            width: 70px;
            height: 70px;
            background: rgba(0, 255, 136, 0.1);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            font-size: 28px;
            color: var(--primary);
        }

        .category-card h3 {
            font-size: 1.1rem;
            margin-bottom: 5px;
            color: var(--light);
        }

        .category-count {
            font-size: 0.8rem;
            color: var(--gray);
        }

        /* Pagination */
        .pagination {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-top: 50px;
        }

        .pagination-item {
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: var(--card-bg);
            border-radius: 10px;
            color: var(--light);
            text-decoration: none;
            transition: all 0.3s ease;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }

        .pagination-item:hover, .pagination-item.active {
            background: var(--primary);
            color: var(--darker);
            border: 1px solid var(--primary);
            box-shadow: var(--glow);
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
            .page-header h1 {
                font-size: 2.5rem;
            }
            
            .search-container {
                flex-direction: column;
            }
            
            .skills-grid {
                grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            }
        }

        @media (max-width: 768px) {
            .nav-links {
                display: none;
            }
            
            .section-title {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
            
            .categories-grid {
                grid-template-columns: repeat(auto-fill, minmax(150px, 1fr));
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
                    <a href="browseSkills" class="active">Browse Skills</a>
                    <a href="howitwork">How It Works</a>
                    <a href="community">Community</a>
                    <a href="about">About</a>
                </div>
            </nav>
        </div>
    </header>

    <!-- Page Header -->
    <section class="page-header">
        <div class="container">
            <h1>Browse Skills</h1>
            <p>Discover thousands of skills offered by our community members. Find what you need or get inspired to learn something new.</p>
        </div>
    </section>

    <!-- Search and Filter Section -->
    <section class="search-filter">
        <div class="container">
            <div class="search-container">
                <div class="search-box">
                    <i class="fas fa-search search-icon"></i>
                    <input type="text" class="search-input" placeholder="Search for skills, categories, or users...">
                </div>
                <div class="filter-toggle" id="filterToggle">
                    <i class="fas fa-sliders-h"></i>
                    <span>Filters</span>
                </div>
            </div>
            <div class="filters-container" id="filtersContainer">
                <div class="filter-group">
                    <div class="filter-label">Category</div>
                    <select class="filter-select">
                        <option value="">All Categories</option>
                        <option value="technology">Technology</option>
                        <option value="creative">Creative Arts</option>
                        <option value="language">Languages</option>
                        <option value="fitness">Health & Fitness</option>
                        <option value="business">Business</option>
                        <option value="diy">DIY & Crafts</option>
                        <option value="music">Music</option>
                        <option value="cooking">Cooking</option>
                    </select>
                </div>
                <div class="filter-group">
                    <div class="filter-label">Location</div>
                    <select class="filter-select">
                        <option value="">Any Location</option>
                        <option value="online">Online Only</option>
                        <option value="local">Local Only</option>
                        <option value="new-york">New York</option>
                        <option value="london">London</option>
                        <option value="tokyo">Tokyo</option>
                        <option value="sydney">Sydney</option>
                    </select>
                </div>
                <div class="filter-group">
                    <div class="filter-label">Skill Level</div>
                    <select class="filter-select">
                        <option value="">Any Level</option>
                        <option value="beginner">Beginner</option>
                        <option value="intermediate">Intermediate</option>
                        <option value="advanced">Advanced</option>
                        <option value="expert">Expert</option>
                    </select>
                </div>
                <div class="filter-group">
                    <div class="filter-label">Sort By</div>
                    <select class="filter-select">
                        <option value="recent">Most Recent</option>
                        <option value="popular">Most Popular</option>
                        <option value="rating">Highest Rated</option>
                        <option value="credits">Credit Value</option>
                    </select>
                </div>
            </div>
        </div>
    </section>

    <!-- Skills Grid -->
    <section class="skills-section">
        <div class="container">
            <div class="section-title">
                <h2>Available Skills</h2>
                <div class="sort-options">
                    <span class="sort-label">Sort by:</span>
                    <select class="sort-select">
                        <option value="recent">Most Recent</option>
                        <option value="popular">Most Popular</option>
                        <option value="rating">Highest Rated</option>
                    </select>
                </div>
            </div>
            <div class="skills-grid">
                <!-- Skill Card 1 -->
                <div class="skill-card">
                    <div class="online-indicator"></div>
                    <div class="skill-header">
                        <div class="skill-icon">
                            <i class="fas fa-code"></i>
                        </div>
                        <div class="skill-info">
                            <h3>Web Development</h3>
                            <div class="skill-category">
                                <i class="fas fa-tag"></i>
                                <span>Technology</span>
                            </div>
                        </div>
                    </div>
                    <div class="skill-body">
                        <p class="skill-description">Learn to build responsive websites using HTML, CSS, JavaScript and modern frameworks.</p>
                        <div class="skill-meta">
                            <span><i class="far fa-clock"></i> 10 sessions</span>
                            <span><i class="fas fa-coins"></i> 120 credits</span>
                            <span><i class="fas fa-map-marker-alt"></i> Online</span>
                        </div>
                        <div class="skill-user">
                            <div class="user-avatar">
                                <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Alex Chen">
                            </div>
                            <div class="user-info">
                                <h4>Alex Chen</h4>
                                <p>Senior Developer</p>
                            </div>
                            <div class="user-rating">
                                <div class="rating-stars">
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star-half-alt"></i>
                                </div>
                                <span class="rating-value">4.7</span>
                            </div>
                        </div>
                        <div class="skill-actions">
                            <button class="btn-skill btn-offer">Make Offer</button>
                            <button class="btn-skill btn-details">View Details</button>
                        </div>
                    </div>
                </div>

                <!-- Skill Card 2 -->
                <div class="skill-card">
                    <div class="skill-header">
                        <div class="skill-icon">
                            <i class="fas fa-guitar"></i>
                        </div>
                        <div class="skill-info">
                            <h3>Guitar Lessons</h3>
                            <div class="skill-category">
                                <i class="fas fa-tag"></i>
                                <span>Music</span>
                            </div>
                        </div>
                    </div>
                    <div class="skill-body">
                        <p class="skill-description">Beginner to intermediate guitar lessons. Learn chords, strumming patterns, and popular songs.</p>
                        <div class="skill-meta">
                            <span><i class="far fa-clock"></i> 8 sessions</span>
                            <span><i class="fas fa-coins"></i> 90 credits</span>
                            <span><i class="fas fa-map-marker-alt"></i> London, UK</span>
                        </div>
                        <div class="skill-user">
                            <div class="user-avatar">
                                <img src="https://images.unsplash.com/photo-1494790108755-2616b612b786?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Sarah Johnson">
                            </div>
                            <div class="user-info">
                                <h4>Sarah Johnson</h4>
                                <p>Music Teacher</p>
                            </div>
                            <div class="user-rating">
                                <div class="rating-stars">
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                </div>
                                <span class="rating-value">5.0</span>
                            </div>
                        </div>
                        <div class="skill-actions">
                            <button class="btn-skill btn-offer">Make Offer</button>
                            <button class="btn-skill btn-details">View Details</button>
                        </div>
                    </div>
                </div>

                <!-- Skill Card 3 -->
                <div class="skill-card">
                    <div class="online-indicator"></div>
                    <div class="skill-header">
                        <div class="skill-icon">
                            <i class="fas fa-utensils"></i>
                        </div>
                        <div class="skill-info">
                            <h3>Italian Cooking</h3>
                            <div class="skill-category">
                                <i class="fas fa-tag"></i>
                                <span>Cooking</span>
                            </div>
                        </div>
                    </div>
                    <div class="skill-body">
                        <p class="skill-description">Master the art of authentic Italian cuisine from pasta to desserts with hands-on lessons.</p>
                        <div class="skill-meta">
                            <span><i class="far fa-clock"></i> 6 sessions</span>
                            <span><i class="fas fa-coins"></i> 150 credits</span>
                            <span><i class="fas fa-map-marker-alt"></i> Online</span>
                        </div>
                        <div class="skill-user">
                            <div class="user-avatar">
                                <img src="https://images.unsplash.com/photo-1544005313-94ddf0286df2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Maria Rossi">
                            </div>
                            <div class="user-info">
                                <h4>Maria Rossi</h4>
                                <p>Professional Chef</p>
                            </div>
                            <div class="user-rating">
                                <div class="rating-stars">
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="far fa-star"></i>
                                </div>
                                <span class="rating-value">4.2</span>
                            </div>
                        </div>
                        <div class="skill-actions">
                            <button class="btn-skill btn-offer">Make Offer</button>
                            <button class="btn-skill btn-details">View Details</button>
                        </div>
                    </div>
                </div>

                <!-- Skill Card 4 -->
                <div class="skill-card">
                    <div class="skill-header">
                        <div class="skill-icon">
                            <i class="fas fa-language"></i>
                        </div>
                        <div class="skill-info">
                            <h3>Spanish Conversation</h3>
                            <div class="skill-category">
                                <i class="fas fa-tag"></i>
                                <span>Languages</span>
                            </div>
                        </div>
                    </div>
                    <div class="skill-body">
                        <p class="skill-description">Improve your Spanish through conversational practice with a native speaker.</p>
                        <div class="skill-meta">
                            <span><i class="far fa-clock"></i> 12 sessions</span>
                            <span><i class="fas fa-coins"></i> 80 credits</span>
                            <span><i class="fas fa-map-marker-alt"></i> Madrid, Spain</span>
                        </div>
                        <div class="skill-user">
                            <div class="user-avatar">
                                <img src="https://images.unsplash.com/photo-1500648767791-00dcc994a43e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Carlos Mendez">
                            </div>
                            <div class="user-info">
                                <h4>Carlos Mendez</h4>
                                <p>Language Tutor</p>
                            </div>
                            <div class="user-rating">
                                <div class="rating-stars">
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star-half-alt"></i>
                                </div>
                                <span class="rating-value">4.6</span>
                            </div>
                        </div>
                        <div class="skill-actions">
                            <button class="btn-skill btn-offer">Make Offer</button>
                            <button class="btn-skill btn-details">View Details</button>
                        </div>
                    </div>
                </div>

                <!-- Skill Card 5 -->
                <div class="skill-card">
                    <div class="online-indicator"></div>
                    <div class="skill-header">
                        <div class="skill-icon">
                            <i class="fas fa-paint-brush"></i>
                        </div>
                        <div class="skill-info">
                            <h3>Digital Illustration</h3>
                            <div class="skill-category">
                                <i class="fas fa-tag"></i>
                                <span>Creative Arts</span>
                            </div>
                        </div>
                    </div>
                    <div class="skill-body">
                        <p class="skill-description">Learn digital painting techniques using Procreate and Adobe Illustrator.</p>
                        <div class="skill-meta">
                            <span><i class="far fa-clock"></i> 8 sessions</span>
                            <span><i class="fas fa-coins"></i> 110 credits</span>
                            <span><i class="fas fa-map-marker-alt"></i> Online</span>
                        </div>
                        <div class="skill-user">
                            <div class="user-avatar">
                                <img src="https://images.unsplash.com/photo-1489424731084-a5d8b219a5bb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Jamie Wilson">
                            </div>
                            <div class="user-info">
                                <h4>Jamie Wilson</h4>
                                <p>Graphic Designer</p>
                            </div>
                            <div class="user-rating">
                                <div class="rating-stars">
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                </div>
                                <span class="rating-value">5.0</span>
                            </div>
                        </div>
                        <div class="skill-actions">
                            <button class="btn-skill btn-offer">Make Offer</button>
                            <button class="btn-skill btn-details">View Details</button>
                        </div>
                    </div>
                </div>

                <!-- Skill Card 6 -->
                <div class="skill-card">
                    <div class="skill-header">
                        <div class="skill-icon">
                            <i class="fas fa-dumbbell"></i>
                        </div>
                        <div class="skill-info">
                            <h3>Personal Training</h3>
                            <div class="skill-category">
                                <i class="fas fa-tag"></i>
                                <span>Health & Fitness</span>
                            </div>
                        </div>
                    </div>
                    <div class="skill-body">
                        <p class="skill-description">Customized workout plans and personal training sessions for your fitness goals.</p>
                        <div class="skill-meta">
                            <span><i class="far fa-clock"></i> 10 sessions</span>
                            <span><i class="fas fa-coins"></i> 140 credits</span>
                            <span><i class="fas fa-map-marker-alt"></i> New York, USA</span>
                        </div>
                        <div class="skill-user">
                            <div class="user-avatar">
                                <img src="https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Mike Thompson">
                            </div>
                            <div class="user-info">
                                <h4>Mike Thompson</h4>
                                <p>Certified Trainer</p>
                            </div>
                            <div class="user-rating">
                                <div class="rating-stars">
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="fas fa-star"></i>
                                    <i class="far fa-star"></i>
                                </div>
                                <span class="rating-value">4.1</span>
                            </div>
                        </div>
                        <div class="skill-actions">
                            <button class="btn-skill btn-offer">Make Offer</button>
                            <button class="btn-skill btn-details">View Details</button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Pagination -->
            <div class="pagination">
                <a href="#" class="pagination-item"><i class="fas fa-chevron-left"></i></a>
                <a href="#" class="pagination-item active">1</a>
                <a href="#" class="pagination-item">2</a>
                <a href="#" class="pagination-item">3</a>
                <a href="#" class="pagination-item">4</a>
                <a href="#" class="pagination-item">5</a>
                <a href="#" class="pagination-item"><i class="fas fa-chevron-right"></i></a>
            </div>
        </div>
    </section>

    <!-- Categories Section -->
    <section class="categories-section">
        <div class="container">
            <div class="section-title">
                <h2>Browse by Category</h2>
                <p>Explore skills organized by popular categories</p>
            </div>
            <div class="categories-grid">
                <div class="category-card">
                    <div class="category-icon">
                        <i class="fas fa-laptop-code"></i>
                    </div>
                    <h3>Technology</h3>
                    <div class="category-count">1,247 skills</div>
                </div>
                <div class="category-card">
                    <div class="category-icon">
                        <i class="fas fa-palette"></i>
                    </div>
                    <h3>Creative Arts</h3>
                    <div class="category-count">892 skills</div>
                </div>
                <div class="category-card">
                    <div class="category-icon">
                        <i class="fas fa-language"></i>
                    </div>
                    <h3>Languages</h3>
                    <div class="category-count">734 skills</div>
                </div>
                <div class="category-card">
                    <div class="category-icon">
                        <i class="fas fa-heartbeat"></i>
                    </div>
                    <h3>Health & Fitness</h3>
                    <div class="category-count">568 skills</div>
                </div>
                <div class="category-card">
                    <div class="category-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <h3>Business</h3>
                    <div class="category-count">421 skills</div>
                </div>
                <div class="category-card">
                    <div class="category-icon">
                        <i class="fas fa-tools"></i>
                    </div>
                    <h3>DIY & Crafts</h3>
                    <div class="category-count">387 skills</div>
                </div>
                <div class="category-card">
                    <div class="category-icon">
                        <i class="fas fa-music"></i>
                    </div>
                    <h3>Music</h3>
                    <div class="category-count">315 skills</div>
                </div>
                <div class="category-card">
                    <div class="category-icon">
                        <i class="fas fa-utensils"></i>
                    </div>
                    <h3>Cooking</h3>
                    <div class="category-count">298 skills</div>
                </div>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="cta">
        <div class="container">
            <h2>Ready to Share Your Skills?</h2>
            <p>Join thousands of community members who are already exchanging skills and knowledge.</p>
            <button onclick="window.location.href='registration'" class="btn btn-register">List Your Skill Today</button>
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
        // Toggle filters visibility
        document.addEventListener('DOMContentLoaded', function() {
            const filterToggle = document.getElementById('filterToggle');
            const filtersContainer = document.getElementById('filtersContainer');
            
            filterToggle.addEventListener('click', function() {
                filtersContainer.classList.toggle('active');
                
                if (filtersContainer.classList.contains('active')) {
                    filterToggle.innerHTML = '<i class="fas fa-sliders-h"></i> <span>Hide Filters</span>';
                } else {
                    filterToggle.innerHTML = '<i class="fas fa-sliders-h"></i> <span>Filters</span>';
                }
            });
            
            // Animation on scroll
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

            // Animate skill cards
            const skillCards = document.querySelectorAll('.skill-card');
            skillCards.forEach((card, index) => {
                card.style.opacity = 0;
                card.style.transform = 'translateY(30px)';
                card.style.transition = `opacity 0.5s ease, transform 0.5s ease ${index * 0.1}s`;
                observer.observe(card);
            });

            // Animate category cards
            const categoryCards = document.querySelectorAll('.category-card');
            categoryCards.forEach((card, index) => {
                card.style.opacity = 0;
                card.style.transform = 'translateY(30px)';
                card.style.transition = `opacity 0.5s ease, transform 0.5s ease ${index * 0.1}s`;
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
            
            // Skill card interaction
            const skillActions = document.querySelectorAll('.btn-skill');
            skillActions.forEach(button => {
                button.addEventListener('click', function(e) {
                    e.stopPropagation();
                    
                    if (this.classList.contains('btn-offer')) {
                        this.textContent = 'Offer Sent!';
                        this.style.background = 'var(--secondary)';
                        setTimeout(() => {
                            this.textContent = 'Make Offer';
                            this.style.background = 'transparent';
                        }, 2000);
                    }
                });
            });
            
            // Search functionality
            const searchInput = document.querySelector('.search-input');
            searchInput.addEventListener('input', function() {
                const searchTerm = this.value.toLowerCase();
                const skillCards = document.querySelectorAll('.skill-card');
                
                skillCards.forEach(card => {
                    const skillTitle = card.querySelector('h3').textContent.toLowerCase();
                    const skillDescription = card.querySelector('.skill-description').textContent.toLowerCase();
                    const skillCategory = card.querySelector('.skill-category span').textContent.toLowerCase();
                    
                    if (skillTitle.includes(searchTerm) || skillDescription.includes(searchTerm) || skillCategory.includes(searchTerm)) {
                        card.style.display = 'block';
                    } else {
                        card.style.display = 'none';
                    }
                });
            });
        });
    </script>
</body>
</html>