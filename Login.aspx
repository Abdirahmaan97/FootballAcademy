<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="FootballAcademy.Login" %>
<!DOCTYPE html>
<html lang="so">
<head runat="server">
    <title>Football Management | Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap');
        
        :root {
            --navy: #0A2540;
            --royal-blue: #1E40AF;
            --sky-blue: #38BDF8;
            --emerald: #10B981;
            --amber: #F59E0B;
            --pure-white: #FFFFFF;
            --gray-50: #F9FAFB;
            --gray-100: #F3F4F6;
            --gray-200: #E5E7EB;
            --gray-800: #1F2937;
            --shadow-xl: 0 35px 60px rgba(0, 0, 0, 0.2);
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        html, body {
            width: 100%;
            height: 100%;
            overflow: hidden;
        }
        
        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #0A2540 0%, #1E40AF 100%);
            color: var(--gray-800);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        
        /* Login Container */
        .login-container {
            width: 100%;
            max-width: 500px;
            margin: 0 auto;
            animation: slideIn 0.6s ease-out;
        }
        
        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        /* Login Card - Fits All Content */
        .login-card {
            background: var(--pure-white);
            border-radius: 20px;
            padding: 40px 35px;
            box-shadow: var(--shadow-xl);
            height:100%;
            max-height:540px;
            border: 1px solid var(--gray-200);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .login-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 45px 70px rgba(0, 0, 0, 0.25);
        }
        
        /* Card Header */
        .card-header {
            text-align: center;
            margin-bottom: 35px;
        }
        
        .logo-wrapper {
            width: 80px;
            height: 80px;
            margin: 0 auto 20px;
            position: relative;
        }
        
        .logo-circle {
            width: 100%;
            height: 100%;
            background: var(--royal-blue);
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 8px 20px rgba(30, 64, 175, 0.2);
            transition: transform 0.3s ease;
        }
        
        .login-card:hover .logo-circle {
            transform: rotate(5deg) scale(1.05);
        }
        
        .logo-circle i {
            font-size: 28px;
            color: white;
        }
        
        .app-title {
            font-size: 28px;
            font-weight: 800;
            color: var(--navy);
            margin-bottom: 6px;
        }
        
        .app-subtitle {
            color: var(--royal-blue);
            font-size: 12px;
            letter-spacing: 2px;
            text-transform: uppercase;
            font-weight: 600;
        }
        
        /* Form */
        .form-container {
            margin-bottom: 30px;
        }
        
        .form-field {
            margin-bottom: 24px;
        }
        
        .field-label {
            display: block;
            margin-bottom: 8px;
            color: var(--navy);
            font-weight: 600;
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .input-box {
            position: relative;
        }
        
        .text-input {
            width: 100%;
            padding: 16px 20px 16px 50px;
            background: var(--gray-50);
            border: 2px solid var(--gray-200);
            border-radius: 12px;
            font-size: 15px;
            color: var(--gray-800);
            transition: all 0.3s ease;
            outline: none;
            font-weight: 500;
        }
        
        .text-input:focus {
            background: var(--pure-white);
            border-color: var(--sky-blue);
            box-shadow: 0 0 0 3px rgba(56, 189, 248, 0.1);
        }
        
        .text-input::placeholder {
            color: #9CA3AF;
        }
        
        .input-icon {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--royal-blue);
            font-size: 18px;
        }
        
        .eye-toggle {
            position: absolute;
            right: 20px;
            top: 50%;
            transform: translateY(-50%);
            background: var(--gray-100);
            border: none;
            color: #6B7280;
            cursor: pointer;
            width: 36px;
            height: 36px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s ease;
        }
        
        .eye-toggle:hover {
            background: var(--sky-blue);
            color: white;
        }
        
        /* Login Button */
        .login-button {
            width: 100%;
            padding: 18px;
            background: var(--royal-blue);
            color: white;
            border: none;
            border-radius: 12px;
            font-weight: 700;
            font-size: 15px;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 5px;
            box-shadow: 0 10px 25px rgba(30, 64, 175, 0.2);
        }
        
        .login-button:hover {
            background: var(--navy);
            transform: translateY(-2px);
            box-shadow: 0 15px 35px rgba(30, 64, 175, 0.3);
        }
        
        /* Quick Links */
        .quick-links {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 25px;
            padding-top: 25px;
            border-top: 1px solid var(--gray-100);
        }
        
        .quick-link {
            color: var(--royal-blue);
            text-decoration: none;
            font-size: 12px;
            font-weight: 500;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 4px;
            padding: 8px 10px;
            border-radius: 8px;
            transition: all 0.3s ease;
            min-width: 85px;
        }
        
        .quick-link:hover {
            background: var(--gray-50);
            color: var(--navy);
            transform: translateY(-2px);
        }
        
        .quick-link i {
            font-size: 16px;
        }
        
        .quick-link span {
            font-size: 10px;
            text-align: center;
        }
        
        /* Security Badge */
        .security-badge {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            background: var(--gray-50);
            padding: 10px 18px;
            border-radius: 16px;
            color: var(--emerald);
            font-size: 11px;
            font-weight: 600;
            border: 1px solid var(--gray-200);
            margin-top: 25px;
        }
        
        .badge-icon {
            animation: pulse 2s infinite;
        }
        
        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.1); }
        }
        
        /* Mobile Responsive */
        @media (max-width: 576px) {
            body {
                padding: 15px;
                align-items: flex-start;
            }
            
            .login-container {
                max-width: 100%;
                margin-top: 20px;
                margin-bottom: 20px;
            }
            
            .login-card {
                padding: 35px 25px;
                border-radius: 18px;
            }
            
            .app-title {
                font-size: 24px;
            }
            
            .logo-wrapper {
                width: 70px;
                height: 70px;
                margin-bottom: 15px;
            }
            
            .logo-circle {
                border-radius: 14px;
            }
            
            .logo-circle i {
                font-size: 24px;
            }
            
            .card-header {
                margin-bottom: 25px;
            }
            
            .form-field {
                margin-bottom: 20px;
            }
            
            .text-input {
                padding: 14px 18px 14px 45px;
                font-size: 14px;
            }
            
            .input-icon {
                left: 18px;
                font-size: 16px;
            }
            
            .eye-toggle {
                right: 18px;
                width: 32px;
                height: 32px;
            }
            
            .login-button {
                padding: 16px;
                font-size: 14px;
            }
            
            .quick-links {
                gap: 15px;
                margin-top: 20px;
                padding-top: 20px;
            }
            
            .quick-link {
                min-width: 75px;
                padding: 6px 8px;
            }
            
            .security-badge {
                padding: 8px 16px;
                font-size: 10px;
                margin-top: 20px;
            }
        }
        
        /* Small Height Screens */
        @media (max-height: 700px) {
            body {
                padding: 10px;
                align-items: flex-start;
            }
            
            .login-container {
                margin-top: 10px;
                margin-bottom: 10px;
            }
            
            .login-card {
                padding: 30px 25px;
            }
            
            .card-header {
                margin-bottom: 25px;
            }
            
            .logo-wrapper {
                width: 65px;
                height: 65px;
                margin-bottom: 15px;
            }
            
            .logo-circle i {
                font-size: 22px;
            }
            
            .app-title {
                font-size: 22px;
            }
            
            .form-field {
                margin-bottom: 18px;
            }
            
            .text-input {
                padding: 13px 16px 13px 42px;
                font-size: 14px;
            }
            
            .login-button {
                padding: 15px;
            }
            
            .quick-links {
                margin-top: 18px;
                padding-top: 18px;
            }
            
            .security-badge {
                margin-top: 18px;
            }
        }
        
        /* Very Small Screens */
        @media (max-width: 350px) {
            .login-card {
                padding: 25px 20px;
            }
            
            .app-title {
                font-size: 20px;
            }
            
            .app-subtitle {
                font-size: 10px;
                letter-spacing: 1.5px;
            }
            
            .quick-links {
                flex-direction: column;
                gap: 10px;
                align-items: stretch;
            }
            
            .quick-link {
                min-width: auto;
                flex-direction: row;
                justify-content: center;
                gap: 8px;
            }
            
            .quick-link i {
                margin: 0;
            }
        }
        
        /* Landscape Mode */
        @media (orientation: landscape) and (max-height: 500px) {
            body {
                padding: 10px;
                align-items: center;
            }
            
            .login-container {
                max-width: 380px;
            }
            
            .login-card {
                padding: 25px 30px;
            }
            
            .card-header {
                margin-bottom: 20px;
            }
            
            .logo-wrapper {
                width: 60px;
                height: 60px;
                margin-bottom: 12px;
            }
            
            .app-title {
                font-size: 20px;
            }
            
            .form-field {
                margin-bottom: 15px;
            }
            
            .text-input {
                padding: 12px 16px 12px 40px;
                font-size: 13px;
            }
            
            .login-button {
                padding: 14px;
                font-size: 13px;
            }
            
            .quick-links {
                margin-top: 15px;
                padding-top: 15px;
            }
            
            .security-badge {
                margin-top: 15px;
                padding: 8px 14px;
                font-size: 10px;
            }
        }
        
        /* Prevent Scrolling */
        body, html {
            overscroll-behavior: none;
            -webkit-overflow-scrolling: none;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container animate__animated animate__fadeIn">
            <div class="login-card">
                <!-- Header -->
                <div class="card-header">
                    <div class="logo-wrapper">
                        <div class="logo-circle">
                            <i class="bi bi-dribbble"></i>
                        </div>
                    </div>
                    <h1 class="app-title"> Academy Management</h1>
                    <p class="app-subtitle">System</p>
                </div>
                
                <!-- Form -->
                <div class="form-container">
                    <div class="form-field">
                        <label class="field-label" for="txtUser">Username</label>
                        <div class="input-box">
                            <i class="bi bi-person input-icon"></i>
                            <asp:TextBox ID="txtUser" runat="server" CssClass="text-input" placeholder="Enter your username"></asp:TextBox>
                        </div>
                    </div>
                    
                    <div class="form-field">
                        <label class="field-label" for="txtPass">Password</label>
                        <div class="input-box">
                            <i class="bi bi-lock input-icon"></i>
                            <asp:TextBox ID="txtPass" runat="server" CssClass="text-input" TextMode="Password" placeholder="Enter your password"></asp:TextBox>
                            <button type="button" class="eye-toggle" id="eyeToggle">
                                <i class="bi bi-eye"></i>
                            </button>
                        </div>
                    </div>
                    
                    <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="login-button" OnClick="btnLogin_Click" />
                </div>
                
                <!-- Quick Links -->
                <div class="quick-links">
                    <a href="Forgetpassword.aspx" class="quick-link">
                        <i class="bi bi-key-fill"></i>
                        <span>Reset Password</span>
                    </a>
                    <a href="#" class="quick-link">
                        <i class="bi bi-shield-check"></i>
                        <span>Security</span>
                    </a>
                    <a href="Default.aspx" class="quick-link">
        <i class="bi bi-house-door-fill"></i>
        <span>Home</span>
    </a>
                </div>
                
                <!-- Security Badge -->
                <div class="security-badge">
                    <i class="bi bi-shield-fill-check badge-icon"></i>
                    <span>Secure Connection • Professional Grade</span>
                </div>
            </div>
        </div>
    </form>

    <script>
        // Password toggle
        const eyeToggle = document.getElementById('eyeToggle');
        const passwordField = document.getElementById('<%= txtPass.ClientID %>');

        eyeToggle.addEventListener('click', function () {
            const type = passwordField.type === 'password' ? 'text' : 'password';
            passwordField.type = type;

            const icon = this.querySelector('i');
            icon.classList.toggle('bi-eye');
            icon.classList.toggle('bi-eye-slash');
        });

        // Form validation
        document.getElementById('<%= btnLogin.ClientID %>').addEventListener('click', function(e) {
            const username = document.getElementById('<%= txtUser.ClientID %>').value.trim();
            const password = passwordField.value.trim();
            
            if (!username || !password) {
                e.preventDefault();
                
                // Highlight empty fields
                if (!username) {
                    const userField = document.getElementById('<%= txtUser.ClientID %>');
                    userField.style.borderColor = '#EF4444';
                    setTimeout(() => userField.style.borderColor = '', 1000);
                }

                if (!password) {
                    passwordField.style.borderColor = '#EF4444';
                    setTimeout(() => passwordField.style.borderColor = '', 1000);
                }

                // Show error
                Swal.fire({
                    icon: 'warning',
                    title: 'Required Fields',
                    text: 'Please enter both username and password',
                    confirmButtonColor: '#1E40AF',
                    background: '#FFFFFF',
                    color: '#0A2540',
                    confirmButtonText: 'OK'
                });

                return false;
            }
        });

        // Prevent scrolling
        document.addEventListener('wheel', function (e) {
            e.preventDefault();
        }, { passive: false });

        document.addEventListener('touchmove', function (e) {
            e.preventDefault();
        }, { passive: false });

        document.addEventListener('keydown', function (e) {
            // Prevent space, arrow keys, page up/down
            if ([32, 33, 34, 37, 38, 39, 40].includes(e.keyCode)) {
                e.preventDefault();
            }
        });

        // Ensure all content fits on load
        window.addEventListener('load', function () {
            const card = document.querySelector('.login-card');
            const container = document.querySelector('.login-container');

            // Force no overflow
            card.style.overflow = 'visible';
            container.style.overflow = 'visible';

            // Check if card fits in viewport
            const cardHeight = card.offsetHeight;
            const viewportHeight = window.innerHeight;

            if (cardHeight > viewportHeight) {
                // Reduce padding proportionally
                const currentPadding = parseInt(getComputedStyle(card).paddingTop);
                const excess = cardHeight - viewportHeight;
                const newPadding = Math.max(15, currentPadding - (excess / 2));

                card.style.paddingTop = newPadding + 'px';
                card.style.paddingBottom = newPadding + 'px';
            }
        });

        // Handle resize
        window.addEventListener('resize', function () {
            const card = document.querySelector('.login-card');
            const cardHeight = card.offsetHeight;
            const viewportHeight = window.innerHeight;

            if (cardHeight > viewportHeight) {
                const currentPadding = parseInt(getComputedStyle(card).paddingTop);
                const excess = cardHeight - viewportHeight;
                const newPadding = Math.max(15, currentPadding - (excess / 2));

                card.style.paddingTop = newPadding + 'px';
                card.style.paddingBottom = newPadding + 'px';
            }
        });
    </script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</body>
</html>