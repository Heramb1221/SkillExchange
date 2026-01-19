<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SkillSwap | Register</title>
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
            min-height: 100vh;
            display: flex;
            flex-direction: column;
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

        /* Registration Section */
        .register-section {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 150px 0 80px;
            position: relative;
            overflow: hidden;
        }

        .register-bg {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: radial-gradient(circle at top right, rgba(0, 136, 255, 0.2), transparent 40%),
                        radial-gradient(circle at bottom left, rgba(0, 255, 136, 0.2), transparent 40%);
            z-index: -1;
        }

        .register-container {
            width: 100%;
            max-width: 800px;
            margin: 0 auto;
        }

        .register-card {
            background: var(--card-bg);
            border-radius: 15px;
            padding: 40px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
        }

        .register-card:hover {
            border: 1px solid var(--primary);
            box-shadow: var(--glow);
        }

        .register-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .register-header h1 {
            font-family: 'Orbitron', sans-serif;
            font-size: 2.5rem;
            margin-bottom: 10px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .register-header p {
            color: var(--gray);
        }

        .form-row {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
        }

        .form-group {
            flex: 1;
            margin-bottom: 20px;
        }

        .form-group.full-width {
            width: 100%;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: var(--light);
        }

        .form-group label.optional::after {
            content: " (optional)";
            color: var(--gray);
            font-weight: normal;
        }

        .form-control {
            width: 100%;
            padding: 14px 15px;
            background: rgba(10, 10, 22, 0.7);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 8px;
            color: var(--light);
            font-size: 16px;
            transition: all 0.3s ease;
            font-family: 'Poppins', sans-serif;
        }

        .form-control:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 2px rgba(0, 255, 136, 0.2);
        }

        textarea.form-control {
            min-height: 100px;
            resize: vertical;
        }

        .skills-container {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 10px;
        }

        .skill-tag {
            background: rgba(0, 136, 255, 0.2);
            color: var(--light);
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .skill-tag .remove {
            cursor: pointer;
            color: var(--accent);
        }

        .skills-input-container {
            position: relative;
        }

        .suggestions {
            position: absolute;
            top: 100%;
            left: 0;
            right: 0;
            background: var(--dark);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 8px;
            max-height: 200px;
            overflow-y: auto;
            z-index: 10;
            display: none;
        }

        .suggestion-item {
            padding: 10px 15px;
            cursor: pointer;
            transition: background 0.2s;
        }

        .suggestion-item:hover {
            background: rgba(0, 255, 136, 0.1);
        }

        .register-btn {
            width: 100%;
            padding: 14px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
            color: var(--darker);
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 20px;
        }

        .register-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(37, 117, 252, 0.4);
        }

        .login-link {
            text-align: center;
            margin-top: 25px;
            color: var(--gray);
        }

        .login-link a {
            color: var(--primary);
            text-decoration: none;
            font-weight: 500;
        }

        .login-link a:hover {
            text-decoration: underline;
        }

        .error-message {
            color: var(--accent);
            font-size: 14px;
            margin-top: 5px;
            display: none;
        }

        .password-strength {
            height: 5px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 5px;
            margin-top: 5px;
            overflow: hidden;
        }

        .password-strength-bar {
            height: 100%;
            width: 0;
            transition: width 0.3s ease;
            border-radius: 5px;
        }

        .weak {
            background: var(--accent);
            width: 33%;
        }

        .medium {
            background: #ffaa00;
            width: 66%;
        }

        .strong {
            background: var(--primary);
            width: 100%;
        }

        /* Footer */
        footer {
            background: var(--dark);
            padding: 40px 0 20px;
            border-top: 1px solid rgba(0, 255, 136, 0.2);
        }

        .footer-content {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 40px;
            margin-bottom: 30px;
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
            padding-top: 20px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            color: var(--gray);
            font-size: 0.9rem;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .nav-links {
                display: none;
            }
            
            .register-card {
                padding: 30px 20px;
            }
            
            .form-row {
                flex-direction: column;
                gap: 0;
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
                    <a href="community">Community</a>
                    <a href="about">About</a>
                </div>
                <div class="auth-buttons">
                    <button class="btn btn-login" onclick="window.location.href='login'">Login</button>
                    <button class="btn btn-register" onclick="window.location.href='registration'">Join Now</button>
                </div>
            </nav>
        </div>
    </header>

    <!-- Registration Section -->
    <section class="register-section">
        <div class="register-bg"></div>
        <div class="container">
            <div class="register-container">
                <div class="register-card">
                    <div class="register-header">
                        <h1>Join SkillSwap</h1>
                        <p>Create your account and start exchanging skills today</p>
                    </div>
                    
                    <form id="register-form" action="registerUser" method="POST">
                        <div class="form-row">
                            <div class="form-group">
                                <label for="fullName">Full Name</label>
                                <input type="text" class="form-control" name="fullName" id="fullName" placeholder="Enter your full name">
                                <div class="error-message" id="name-error">Please enter your full name</div>
                            </div>
                        </div>
                        
                        <div class="form-row">
                            <div class="form-group">
                                <label for="email">Email Address</label>
                                <input type="email" class="form-control" name="email" id="email" placeholder="Enter your email">
                                <div class="error-message" id="email-error">Please enter a valid email address</div>
                            </div>
                            
                            <div class="form-group">
                                <label for="phone">Phone Number</label>
                                <input type="tel" class="form-control" id="phone" name="phone" placeholder="Enter your phone number">
                                <div class="error-message" id="phone-error">Please enter a valid phone number (10-15 digits)</div>
                            </div>
                        </div>
                        
                        <div class="form-row">
                            <div class="form-group">
                                <label for="password">Password</label>
                                <input type="password" class="form-control" name="password" id="password" placeholder="Create a password">
                                <div class="password-strength">
                                    <div class="password-strength-bar" id="password-strength-bar"></div>
                                </div>
                                <div class="error-message" id="password-error">Password must be at least 8 characters with uppercase, lowercase, and number</div>
                            </div>
                            
                            <div class="form-group">
                                <label for="confirmPassword">Confirm Password</label>
                                <input type="password" class="form-control" id="confirmPassword" placeholder="Confirm your password">
                                <div class="error-message" id="confirm-password-error">Passwords do not match</div>
                            </div>
                        </div>
                        
                        <div class="form-group full-width">
                            <label for="address">Address</label>
                            <textarea class="form-control" id="address" name="address" placeholder="Enter your full address"></textarea>
                            <div class="error-message" id="address-error">Please enter your address</div>
                        </div>
                        
                        <div class="form-group full-width">
                            <label for="bio" class="optional">Bio / About Me</label>
                            <textarea class="form-control" id="bio" name="bio" placeholder="Tell us about yourself (optional)"></textarea>
                        </div>
                        
                        <div class="form-row">
                            <div class="form-group">
                                <label for="skillsOffered">Skills Offered</label>
                                <div class="skills-input-container">
                                    <input type="text" class="form-control" name="skillsOffered" id="skillsOfferedInput" placeholder="Type a skill and press Enter">
                                    <div class="suggestions" id="skillsOfferedSuggestions"></div>
                                </div>
                                <div class="skills-container" id="skillsOfferedContainer"></div>
                                <div class="error-message" id="skills-offered-error">Please add at least one skill you can offer</div>
                            </div>
                            
                            <div class="form-group">
                                <label for="skillsNeeded">Skills Needed</label>
                                <div class="skills-input-container">
                                    <input type="text" class="form-control" name="skillsNeeded" id="skillsNeededInput" placeholder="Type a skill and press Enter">
                                    <div class="suggestions" id="skillsNeededSuggestions"></div>
                                </div>
                                <div class="skills-container" id="skillsNeededContainer"></div>
                                <div class="error-message" id="skills-needed-error">Please add at least one skill you want to learn</div>
                            </div>
                        </div>
                        
                        <button type="submit" class="register-btn">Create Account</button>
                        
                        <div class="login-link">
                            Already have an account? <a href="login">Sign in here</a>
                        </div>
                    </form>
                </div>
            </div>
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
                <p>&copy; 2025 SkillSwap. All rights reserved. | Designed for Community Skill Exchange</p>
            </div>
        </div>
    </footer>

    <script>
        // Sample skill suggestions
        const skillSuggestions = [
            "Web Development", "Graphic Design", "Digital Marketing", "Photography",
            "Cooking", "Language Teaching", "Music Lessons", "Yoga Instruction",
            "Content Writing", "Video Editing", "SEO Optimization", "Social Media Management",
            "Data Analysis", "Public Speaking", "Financial Planning", "Home Repair",
            "Gardening", "Personal Training", "Career Coaching", "Art Classes"
        ];

        // Initialize skills arrays
        let skillsOffered = [];
        let skillsNeeded = [];

        // DOM elements
        const skillsOfferedInput = document.getElementById('skillsOfferedInput');
        const skillsNeededInput = document.getElementById('skillsNeededInput');
        const skillsOfferedContainer = document.getElementById('skillsOfferedContainer');
        const skillsNeededContainer = document.getElementById('skillsNeededContainer');
        const skillsOfferedSuggestions = document.getElementById('skillsOfferedSuggestions');
        const skillsNeededSuggestions = document.getElementById('skillsNeededSuggestions');

        // Password strength indicator
        const passwordInput = document.getElementById('password');
        const passwordStrengthBar = document.getElementById('password-strength-bar');

        passwordInput.addEventListener('input', function() {
            const password = this.value;
            let strength = 0;
            
            if (password.length >= 8) strength++;
            if (/[a-z]/.test(password)) strength++;
            if (/[A-Z]/.test(password)) strength++;
            if (/[0-9]/.test(password)) strength++;
            if (/[^a-zA-Z0-9]/.test(password)) strength++;
            
            // Update strength bar
            passwordStrengthBar.className = 'password-strength-bar';
            if (strength <= 2) {
                passwordStrengthBar.classList.add('weak');
            } else if (strength <= 4) {
                passwordStrengthBar.classList.add('medium');
            } else {
                passwordStrengthBar.classList.add('strong');
            }
        });
            
            // Add skill on Enter key or when clicking a suggestion
            inputElement.addEventListener('keydown', function(e) {
                if (e.key === 'Enter') {
                    e.preventDefault();
                    const skill = this.value.trim();
                    if (skill && !skillsArray.includes(skill)) {
                        skillsArray.push(skill);
                        renderSkills(containerElement, skillsArray);
                        this.value = '';
                        suggestionsElement.style.display = 'none';
                    }
                }
            });
            
            // Click suggestion to add skill
            suggestionsElement.addEventListener('click', function(e) {
                if (e.target.classList.contains('suggestion-item')) {
                    const skill = e.target.getAttribute('data-skill');
                    if (!skillsArray.includes(skill)) {
                        skillsArray.push(skill);
                        renderSkills(containerElement, skillsArray);
                        inputElement.value = '';
                        suggestionsElement.style.display = 'none';
                    }
                }
            });
            
            // Hide suggestions when clicking elsewhere
            document.addEventListener('click', function(e) {
                if (!inputElement.contains(e.target) && !suggestionsElement.contains(e.target)) {
                    suggestionsElement.style.display = 'none';
                }
            });
        }

        // Render skills as tags
        function renderSkills(container, skills) {
            container.innerHTML = skills.map(skill => `
                <div class="skill-tag">
                    ${skill}
                    <span class="remove" data-skill="${skill}">&times;</span>
                </div>
            `).join('');
            
            // Add remove functionality
            container.querySelectorAll('.remove').forEach(removeBtn => {
                removeBtn.addEventListener('click', function() {
                    const skillToRemove = this.getAttribute('data-skill');
                    const index = skills.indexOf(skillToRemove);
                    if (index > -1) {
                        skills.splice(index, 1);
                        renderSkills(container, skills);
                    }
                });
            });
        }

        // Initialize skill inputs
        setupSkillInput(skillsOfferedInput, skillsOfferedSuggestions, skillsOffered, skillsOfferedContainer);
        setupSkillInput(skillsNeededInput, skillsNeededSuggestions, skillsNeeded, skillsNeededContainer);

        // Form validation and submission
        const registerForm = document.getElementById('register-form');
        
        registerForm.addEventListener('submit', function(e) {
            e.preventDefault();
            
            // Reset errors
            document.querySelectorAll('.error-message').forEach(el => {
                el.style.display = 'none';
            });
            
            let isValid = true;
            
            // Validate full name
            const fullName = document.getElementById('fullName').value.trim();
            if (fullName.length < 2) {
                document.getElementById('name-error').style.display = 'block';
                isValid = false;
            }
            
            // Validate email
            const email = document.getElementById('email').value.trim();
            if (!validateEmail(email)) {
                document.getElementById('email-error').style.display = 'block';
                isValid = false;
            }
            
            // Validate phone
            const phone = document.getElementById('phone').value.trim();
            if (!validatePhone(phone)) {
                document.getElementById('phone-error').style.display = 'block';
                isValid = false;
            }
            
            // Validate password
            const password = document.getElementById('password').value;
            if (!validatePassword(password)) {
                document.getElementById('password-error').style.display = 'block';
                isValid = false;
            }
            
            // Validate confirm password
            const confirmPassword = document.getElementById('confirmPassword').value;
            if (password !== confirmPassword) {
                document.getElementById('confirm-password-error').style.display = 'block';
                isValid = false;
            }
            
            // Validate address
            const address = document.getElementById('address').value.trim();
            if (address.length < 10) {
                document.getElementById('address-error').style.display = 'block';
                isValid = false;
            }
            
            // Validate skills offered
            if (skillsOffered.length === 0) {
                document.getElementById('skills-offered-error').style.display = 'block';
                isValid = false;
            }
            
            // Validate skills needed
            if (skillsNeeded.length === 0) {
                document.getElementById('skills-needed-error').style.display = 'block';
                isValid = false;
            }
            
            if (isValid) {
                // In a real application, you would send the data to a server
                // The password would be encrypted before saving
                const formData = {
                    name: fullName,
                    email: email,
                    phone: phone,
                    password: password, // This would be encrypted in a real app
                    address: address,
                    bio: document.getElementById('bio').value.trim(),
                    skillsOffered: skillsOffered,
                    skillsNeeded: skillsNeeded
                };
                
                console.log('Form data:', formData);
                alert('Registration successful! You can now log in to your account.');
                registerForm.reset();
                skillsOffered = [];
                skillsNeeded = [];
                renderSkills(skillsOfferedContainer, skillsOffered);
                renderSkills(skillsNeededContainer, skillsNeeded);
            }
        });
        
        // Validation functions
        function validateEmail(email) {
            const re = /^(([^<>()\[\]\\.,;:\s@"]+(\.[^<>()\[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$/;
            return re.test(String(email).toLowerCase());
        }
        
        function validatePhone(phone) {
            const re = /^[0-9]{10,15}$/;
            return re.test(phone);
        }
        
        function validatePassword(password) {
            return password.length >= 8 && /[a-z]/.test(password) && /[A-Z]/.test(password) && /[0-9]/.test(password);
        }

        // Button hover effects
        const buttons = document.querySelectorAll('.btn, .register-btn');
        buttons.forEach(button => {
            button.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-3px)';
            });
            
            button.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(0)';
            });
        });
    </script>
</body>
</html>