<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>How It Works | SkillSwap - Community Skill Exchange</title>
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

        /* Process Section */
        .process-section {
            padding: 80px 0;
        }

        .process-timeline {
            position: relative;
            max-width: 1000px;
            margin: 0 auto;
        }

        .process-timeline::before {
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

        .process-step {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 80px;
            position: relative;
        }

        .process-step:nth-child(even) {
            flex-direction: row-reverse;
        }

        .step-content {
            width: 45%;
            padding: 30px;
            background: var(--card-bg);
            border-radius: 15px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
        }

        .step-content:hover {
            transform: translateY(-5px);
            border: 1px solid var(--primary);
            box-shadow: var(--glow);
        }

        .step-number {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 60px;
            height: 60px;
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

        .step-icon {
            font-size: 40px;
            margin-bottom: 15px;
            color: var(--primary);
        }

        .step-content h3 {
            font-size: 1.5rem;
            margin-bottom: 15px;
            color: var(--light);
        }

        .step-content p {
            color: var(--gray);
            margin-bottom: 20px;
        }

        .step-features {
            list-style: none;
        }

        .step-features li {
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 10px;
            color: var(--gray);
        }

        .step-features i {
            color: var(--primary);
            font-size: 14px;
        }

        /* Exchange Flow Section */
        .exchange-flow {
            padding: 80px 0;
            background: rgba(5, 5, 16, 0.7);
        }

        .flow-title {
            text-align: center;
            margin-bottom: 50px;
        }

        .flow-title h2 {
            font-family: 'Orbitron', sans-serif;
            font-size: 2.5rem;
            margin-bottom: 15px;
            color: var(--light);
        }

        .flow-title p {
            color: var(--gray);
            max-width: 600px;
            margin: 0 auto;
        }

        .flow-steps {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 30px;
        }

        .flow-step {
            flex: 1;
            min-width: 250px;
            text-align: center;
            padding: 30px 20px;
            background: var(--card-bg);
            border-radius: 15px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
        }

        .flow-step:hover {
            transform: translateY(-10px);
            border: 1px solid var(--primary);
            box-shadow: var(--glow);
        }

        .flow-icon {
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

        .flow-step h3 {
            font-size: 1.3rem;
            margin-bottom: 15px;
            color: var(--light);
        }

        .flow-step p {
            color: var(--gray);
        }

        /* Credit System Section */
        .credit-system {
            padding: 80px 0;
        }

        .credit-content {
            display: flex;
            align-items: center;
            gap: 50px;
        }

        .credit-visual {
            flex: 1;
            display: flex;
            justify-content: center;
        }

        .credit-card {
            width: 300px;
            height: 180px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            border-radius: 15px;
            padding: 20px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            box-shadow: 0 10px 30px rgba(0, 255, 136, 0.3);
            transform: rotate(-5deg);
            transition: transform 0.5s ease;
        }

        .credit-card:hover {
            transform: rotate(0deg) scale(1.05);
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .card-header h3 {
            color: var(--darker);
            font-weight: 700;
        }

        .card-header i {
            font-size: 24px;
            color: var(--darker);
        }

        .card-balance {
            text-align: center;
        }

        .card-balance .label {
            font-size: 14px;
            color: var(--darker);
        }

        .card-balance .amount {
            font-size: 28px;
            font-weight: 700;
            color: var(--darker);
        }

        .credit-info {
            flex: 1;
        }

        .credit-info h2 {
            font-family: 'Orbitron', sans-serif;
            font-size: 2.5rem;
            margin-bottom: 20px;
            color: var(--light);
        }

        .credit-info p {
            color: var(--gray);
            margin-bottom: 30px;
        }

        .credit-features {
            list-style: none;
        }

        .credit-features li {
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .credit-features i {
            width: 30px;
            height: 30px;
            background: rgba(0, 255, 136, 0.2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary);
        }

        /* FAQ Section */
        .faq-section {
            padding: 80px 0;
            background: rgba(5, 5, 16, 0.7);
        }

        .faq-title {
            text-align: center;
            margin-bottom: 50px;
        }

        .faq-title h2 {
            font-family: 'Orbitron', sans-serif;
            font-size: 2.5rem;
            margin-bottom: 15px;
            color: var(--light);
        }

        .faq-container {
            max-width: 800px;
            margin: 0 auto;
        }

        .faq-item {
            margin-bottom: 20px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 10px;
            overflow: hidden;
        }

        .faq-question {
            padding: 20px;
            background: var(--card-bg);
            cursor: pointer;
            display: flex;
            justify-content: space-between;
            align-items: center;
            transition: all 0.3s ease;
        }

        .faq-question:hover {
            background: rgba(16, 18, 32, 0.9);
        }

        .faq-question h3 {
            font-size: 1.2rem;
            color: var(--light);
        }

        .faq-question i {
            color: var(--primary);
            transition: transform 0.3s ease;
        }

        .faq-answer {
            padding: 0 20px;
            max-height: 0;
            overflow: hidden;
            transition: max-height 0.3s ease, padding 0.3s ease;
        }

        .faq-answer p {
            color: var(--gray);
            padding: 10px 0 20px;
        }

        .faq-item.active .faq-question i {
            transform: rotate(180deg);
        }

        .faq-item.active .faq-answer {
            max-height: 200px;
            padding: 0 20px;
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
            .process-timeline::before {
                left: 30px;
            }
            
            .process-step {
                flex-direction: row !important;
                justify-content: flex-start;
                padding-left: 80px;
            }
            
            .step-content {
                width: 100%;
            }
            
            .step-number {
                left: 30px;
            }
            
            .credit-content {
                flex-direction: column;
            }
        }

        @media (max-width: 768px) {
            .nav-links {
                display: none;
            }
            
            .page-header h1 {
                font-size: 2.5rem;
            }
            
            .flow-steps {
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
                    <a href="howitwork" class="active">How It Works</a>
                    <a href="community">Community</a>
                    <a href="about">About</a>
                </div>
            </nav>
        </div>
    </header>

    <!-- Page Header -->
    <section class="page-header">
        <div class="container">
            <h1>How SkillSwap Works</h1>
            <p>Learn how to exchange skills, earn credits, and grow with our community in just a few simple steps.</p>
        </div>
    </section>

    <!-- Process Section -->
    <section class="process-section">
        <div class="container">
            <div class="process-timeline">
                <div class="process-step">
                    <div class="step-content">
                        <div class="step-icon">
                            <i class="fas fa-user-plus"></i>
                        </div>
                        <h3>Create Your Profile</h3>
                        <p>Join our community by creating your personalized profile. List the skills you can teach and those you want to learn.</p>
                        <ul class="step-features">
                            <li><i class="fas fa-check"></i> Set up your bio and location</li>
                            <li><i class="fas fa-check"></i> Add skills you can offer</li>
                            <li><i class="fas fa-check"></i> Specify skills you need</li>
                            <li><i class="fas fa-check"></i> Upload a profile picture</li>
                        </ul>
                    </div>
                    <div class="step-number">1</div>
                    <div class="step-content">
                        <div class="step-icon">
                            <i class="fas fa-search"></i>
                        </div>
                        <h3>Find Skill Matches</h3>
                        <p>Browse our community or use our smart matching system to find perfect skill exchange partners.</p>
                        <ul class="step-features">
                            <li><i class="fas fa-check"></i> Search by skill category</li>
                            <li><i class="fas fa-check"></i> Filter by location or online</li>
                            <li><i class="fas fa-check"></i> View user ratings and reviews</li>
                            <li><i class="fas fa-check"></i> Get AI-powered recommendations</li>
                        </ul>
                    </div>
                </div>
                
                <div class="process-step">
                    <div class="step-content">
                        <div class="step-icon">
                            <i class="fas fa-handshake"></i>
                        </div>
                        <h3>Initiate Exchange</h3>
                        <p>Send exchange requests and negotiate terms with other community members.</p>
                        <ul class="step-features">
                            <li><i class="fas fa-check"></i> Propose skill exchange terms</li>
                            <li><i class="fas fa-check"></i> Use our messaging system</li>
                            <li><i class="fas fa-check"></i> Set meeting schedule</li>
                            <li><i class="fas fa-check"></i> Agree on credit value if needed</li>
                        </ul>
                    </div>
                    <div class="step-number">2</div>
                    <div class="step-content">
                        <div class="step-icon">
                            <i class="fas fa-comments"></i>
                        </div>
                        <h3>Communicate & Coordinate</h3>
                        <p>Use our built-in messaging system to coordinate details with your exchange partner.</p>
                        <ul class="step-features">
                            <li><i class="fas fa-check"></i> Secure in-platform messaging</li>
                            <li><i class="fas fa-check"></i> Schedule reminders</li>
                            <li><i class="fas fa-check"></i> Share resources and materials</li>
                            <li><i class="fas fa-check"></i> Track conversation history</li>
                        </ul>
                    </div>
                </div>
                
                <div class="process-step">
                    <div class="step-content">
                        <div class="step-icon">
                            <i class="fas fa-chalkboard-teacher"></i>
                        </div>
                        <h3>Complete the Exchange</h3>
                        <p>Teach your skill and learn from your partner. Both parties confirm completion.</p>
                        <ul class="step-features">
                            <li><i class="fas fa-check"></i> Conduct skill sessions</li>
                            <li><i class="fas fa-check"></i> Track progress</li>
                            <li><i class="fas fa-check"></i> Confirm completion</li>
                            <li><i class="fas fa-check"></i> Transfer credits if applicable</li>
                        </ul>
                    </div>
                    <div class="step-number">3</div>
                    <div class="step-content">
                        <div class="step-icon">
                            <i class="fas fa-star"></i>
                        </div>
                        <h3>Rate & Review</h3>
                        <p>Share your experience to help build a trustworthy community.</p>
                        <ul class="step-features">
                            <li><i class="fas fa-check"></i> Rate the exchange (1-5 stars)</li>
                            <li><i class="fas fa-check"></i> Write a detailed review</li>
                            <li><i class="fas fa-check"></i> Help others make informed choices</li>
                            <li><i class="fas fa-check"></i> Build your reputation</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Exchange Flow Section -->
    <section class="exchange-flow">
        <div class="container">
            <div class="flow-title">
                <h2>The Exchange Flow</h2>
                <p>From finding a match to completing an exchange, here's how it works in practice</p>
            </div>
            <div class="flow-steps">
                <div class="flow-step">
                    <div class="flow-icon">
                        <i class="fas fa-user-check"></i>
                    </div>
                    <h3>Admin Approval</h3>
                    <p>New registrations are reviewed by admins to ensure community safety and quality.</p>
                </div>
                <div class="flow-step">
                    <div class="flow-icon">
                        <i class="fas fa-bullhorn"></i>
                    </div>
                    <h3>Post Your Skills</h3>
                    <p>List the skills you can teach with details like category, description, and availability.</p>
                </div>
                <div class="flow-step">
                    <div class="flow-icon">
                        <i class="fas fa-exchange-alt"></i>
                    </div>
                    <h3>Exchange Offers</h3>
                    <p>Send or receive exchange proposals. Negotiate terms until both parties agree.</p>
                </div>
                <div class="flow-step">
                    <div class="flow-icon">
                        <i class="fas fa-tasks"></i>
                    </div>
                    <h3>Track Progress</h3>
                    <p>Monitor your ongoing exchanges, messages, and credit balance in your dashboard.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Credit System Section -->
    <section class="credit-system">
        <div class="container">
            <div class="credit-content">
                <div class="credit-visual">
                    <div class="credit-card">
                        <div class="card-header">
                            <h3>SkillSwap Credits</h3>
                            <i class="fas fa-coins"></i>
                        </div>
                        <div class="card-balance">
                            <div class="label">Your Balance</div>
                            <div class="amount">150</div>
                        </div>
                    </div>
                </div>
                <div class="credit-info">
                    <h2>Local Credit System</h2>
                    <p>Our credit system makes skill exchange fair and flexible. Earn credits by teaching and spend them to learn new skills.</p>
                    <ul class="credit-features">
                        <li>
                            <i class="fas fa-plus-circle"></i>
                            <div>
                                <strong>Earn Credits</strong> - Get credits for each skill you teach to others
                            </div>
                        </li>
                        <li>
                            <i class="fas fa-minus-circle"></i>
                            <div>
                                <strong>Spend Credits</strong> - Use credits to request skills without offering one in return
                            </div>
                        </li>
                        <li>
                            <i class="fas fa-chart-line"></i>
                            <div>
                                <strong>Track Balance</strong> - Monitor your credit earnings and spending in real-time
                            </div>
                        </li>
                        <li>
                            <i class="fas fa-shield-alt"></i>
                            <div>
                                <strong>Secure Transactions</strong> - All credit transfers are verified and secure
                            </div>
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </section>

    <!-- FAQ Section -->
    <section class="faq-section">
        <div class="container">
            <div class="faq-title">
                <h2>Frequently Asked Questions</h2>
                <p>Find answers to common questions about using SkillSwap</p>
            </div>
            <div class="faq-container">
                <div class="faq-item">
                    <div class="faq-question">
                        <h3>How long does admin approval take?</h3>
                        <i class="fas fa-chevron-down"></i>
                    </div>
                    <div class="faq-answer">
                        <p>Admin approval typically takes 24-48 hours. We review each registration to ensure community safety and quality standards.</p>
                    </div>
                </div>
                <div class="faq-item">
                    <div class="faq-question">
                        <h3>Can I exchange skills online?</h3>
                        <i class="fas fa-chevron-down"></i>
                    </div>
                    <div class="faq-answer">
                        <p>Yes! Many skills can be exchanged online through video calls, shared documents, and virtual collaboration tools.</p>
                    </div>
                </div>
                <div class="faq-item">
                    <div class="faq-question">
                        <h3>How are credit values determined?</h3>
                        <i class="fas fa-chevron-down"></i>
                    </div>
                    <div class="faq-answer">
                        <p>Credit values are based on skill complexity, time commitment, and market demand. The system suggests values, but users can negotiate.</p>
                    </div>
                </div>
                <div class="faq-item">
                    <div class="faq-question">
                        <h3>What happens if an exchange doesn't go well?</h3>
                        <i class="fas fa-chevron-down"></i>
                    </div>
                    <div class="faq-answer">
                        <p>You can rate your experience and provide feedback. For serious issues, contact admin support who can mediate and take appropriate action.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="cta">
        <div class="container">
            <h2>Ready to Start Swapping Skills?</h2>
            <p>Join our community today and begin your skill exchange journey with thousands of like-minded individuals.</p>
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
                        <li><a href="about">Success Stories</a></li>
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
                <p>&copy; 2023 SkillSwap. All rights reserved. | Designed for Community Skill Exchange</p>
            </div>
        </div>
    </footer>

    <script>
        // FAQ toggle functionality
        document.addEventListener('DOMContentLoaded', function() {
            const faqItems = document.querySelectorAll('.faq-item');
            
            faqItems.forEach(item => {
                const question = item.querySelector('.faq-question');
                
                question.addEventListener('click', () => {
                    // Close all other items
                    faqItems.forEach(otherItem => {
                        if (otherItem !== item) {
                            otherItem.classList.remove('active');
                        }
                    });
                    
                    // Toggle current item
                    item.classList.toggle('active');
                });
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

            // Animate process steps
            const stepContents = document.querySelectorAll('.step-content');
            stepContents.forEach(content => {
                content.style.opacity = 0;
                content.style.transform = 'translateX(30px)';
                content.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                observer.observe(content);
            });

            // Animate flow steps
            const flowSteps = document.querySelectorAll('.flow-step');
            flowSteps.forEach(step => {
                step.style.opacity = 0;
                step.style.transform = 'translateY(30px)';
                step.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                observer.observe(step);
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