<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="FootballAcademy.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Elite Football Academy | Home</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet" />
    
    <style>
        :root { 
            --glass-bg: rgba(255, 255, 255, 0.08);
            --glass-border: rgba(255, 255, 255, 0.15);
            --text-light: #f8f9fa;
        }

        body { 
            background: linear-gradient(135deg, #0A2540 0%, #1E40AF 100%);
            background-attachment: fixed;
            font-family: 'Poppins', sans-serif; 
            color: var(--text-light); 
            scroll-behavior: smooth; 
            margin: 0;
        }

        /* Glass Navbar */
        .navbar { 
            background: rgba(10, 37, 64, 0.8);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid var(--glass-border);
            padding: 15px 0; 
        }
        .navbar-brand { font-weight: 700; color: #fff !important; font-size: 1.5rem; }
        
        .nav-btn-login { 
            color: #fff !important; 
            border: 1px solid var(--glass-border);
            border-radius: 50px; 
            padding: 8px 25px; 
            transition: 0.3s; 
            text-decoration: none;
            background: rgba(255, 255, 255, 0.1);
        }
        .nav-btn-login:hover { background: #fff; color: #0A2540 !important; }

        .nav-btn-join { 
            background: #fff; 
            color: #0A2540 !important; 
            border-radius: 50px; 
            padding: 10px 30px; 
            font-weight: 600; 
            transition: 0.3s; 
            text-decoration: none; 
            display: inline-block;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        }
        .nav-btn-join:hover { transform: translateY(-3px); box-shadow: 0 8px 25px rgba(255,255,255,0.2); }

        /* Hero Section */
        .hero { padding: 120px 0 100px; text-align: center; }
        .hero h1 { font-size: 4rem; font-weight: 800; letter-spacing: -1px; margin-bottom: 20px; }
        .hero p { font-size: 1.2rem; opacity: 0.8; max-width: 700px; margin: 0 auto 40px; }

        /* Stats Bar Glass */
        .stats-bar { margin-top: -30px; margin-bottom: 50px; }
        .stat-item { 
            background: var(--glass-bg);
            backdrop-filter: blur(15px);
            border: 1px solid var(--glass-border);
            padding: 30px; 
            border-radius: 25px; 
            text-align: center; 
            transition: 0.3s;
        }
        .stat-item h3 { color: #fff; font-weight: 700; font-size: 2.5rem; margin-bottom: 5px; }
        .stat-item p { color: rgba(255,255,255,0.6); margin: 0; font-weight: 500; }

        /* Feature Cards Glass */
        .feature-card { 
            background: var(--glass-bg);
            backdrop-filter: blur(10px);
            border: 1px solid var(--glass-border);
            border-radius: 30px; 
            padding: 40px 30px; 
            transition: 0.4s; 
            height: 100%; 
            text-align: center; 
        }
        .feature-card:hover { 
            transform: translateY(-10px); 
            background: rgba(255, 255, 255, 0.12);
            border-color: rgba(255, 255, 255, 0.3);
        }
        .icon-box { 
            width: 70px; 
            height: 70px; 
            background: #fff; 
            color: #0A2540; 
            border-radius: 20px; 
            display: flex; 
            align-items: center; 
            justify-content: center; 
            margin: 0 auto 25px; 
            font-size: 2rem; 
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
        }
        .feature-card h5 { font-weight: 700; color: #fff; margin-bottom: 15px; }
        .feature-card p { color: rgba(255,255,255,0.7); font-size: 0.95rem; line-height: 1.6; }

        /* Section Headings */
        .section-tag { background: rgba(255,255,255,0.1); padding: 8px 20px; border-radius: 50px; font-size: 0.8rem; font-weight: 600; text-transform: uppercase; margin-bottom: 15px; display: inline-block; border: 1px solid var(--glass-border); }

        /* Footer */
        .footer { 
            background: rgba(0, 0, 0, 0.2); 
            backdrop-filter: blur(10px);
            border-top: 1px solid var(--glass-border);
            padding: 80px 0 40px; 
            margin-top: 100px; 
        }
        .footer h5 { font-weight: 700; margin-bottom: 25px; color: #fff; }
        .footer-link { color: rgba(255,255,255,0.6); text-decoration: none; transition: 0.3s; display: block; margin-bottom: 12px; }
        .footer-link:hover { color: #fff; transform: translateX(5px); }
        
        .social-icons a { 
            width: 45px; height: 45px; 
            background: var(--glass-bg); 
            display: inline-flex; align-items: center; justify-content: center; 
            border-radius: 50%; color: #fff; margin-right: 10px; 
            text-decoration: none; border: 1px solid var(--glass-border);
            transition: 0.3s;
        }
        .social-icons a:hover { background: #fff; color: #0A2540; transform: translateY(-3px); }

        @media (max-width: 768px) {
            .hero h1 { font-size: 2.5rem; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-expand-lg sticky-top">
            <div class="container">
                <a class="navbar-brand" href="#"><i class="bi bi-trophy-fill me-2"></i>ACADEMY MANAGMENT</a>
                <div class="ms-auto d-flex align-items-center">
                    <asp:HyperLink ID="lnkLogin" runat="server" NavigateUrl="Login.aspx" CssClass="nav-btn-login me-3">Login</asp:HyperLink>
                    <asp:HyperLink ID="lnkJoin" runat="server" NavigateUrl="RequestAcademy.aspx" CssClass="nav-btn-join">Join System</asp:HyperLink>
                </div>
            </div>
        </nav>

        <section class="hero">
            <div class="container">
                <span class="section-tag">Next Gen Academy Management</span>
                <h1>Digitize Your Football Academy</h1>
                <p>The most advanced platform for managing players, lineups, and performance tracking in one unified glass-interface.</p>
                <a href="#features" class="nav-btn-join">Explore Features <i class="bi bi-arrow-down-short ms-1"></i></a>
            </div>
        </section>

        <div class="container stats-bar">
            <div class="row g-4 justify-content-center">
                <div class="col-6 col-md-3">
                    <div class="stat-item">
                        <h3>50+</h3>
                        <p>Academies Joined</p>
                    </div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="stat-item">
                        <h3>2.5k</h3>
                        <p>Active Players</p>
                    </div>
                </div>
            </div>
        </div>

        <section class="container my-5 py-5" id="features">
            <div class="text-center mb-5">
                <h2 class="fw-bold">Powerful System Features</h2>
                <div style="width: 60px; height: 4px; background: #fff; margin: 20px auto; border-radius: 2px;"></div>
            </div>
            
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="icon-box"><i class="bi bi-person-bounding-box"></i></div>
                        <h5>Manage Players</h5>
                        <p>Complete digital profiles for every player, stats, and performance history with real-time updates.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="icon-box"><i class="bi bi-megaphone"></i></div>
                        <h5>Smart Lineups</h5>
                        <p>Create tactical lineups and notify your squad instantly through our automated broadcast system.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="icon-box"><i class="bi bi-heart-pulse"></i></div>
                        <h5>Medical Tracking</h5>
                        <p>Keep a detailed log of player injuries, recovery progress, and medical clearances safely.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="icon-box"><i class="bi bi-shield-shaded"></i></div>
                        <h5>Team Management</h5>
                        <p>Organize various age categories and squads. Assign coaches and manage training schedules easily.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="icon-box"><i class="bi bi-award"></i></div>
                        <h5>Player Rankings</h5>
                        <p>Auto-generate "Player of the Year" stats based on goals, assists, and match performance points.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="icon-box"><i class="bi bi-graph-up-arrow"></i></div>
                        <h5>Analytics Hub</h5>
                        <p>Deep dive into academy growth with visual reports and attendance tracking dashboards.</p>
                    </div>
                </div>
            </div>
        </section>

        <footer class="footer">
            <div class="container">
                <div class="row g-5">
                    <div class="col-lg-4 text-center text-lg-start">
                        <h5 class="text-white">ACADEMY MANAGMENT</h5>
                        <p style="color: rgba(255,255,255,0.6);">Leading the digital transformation of Somali football academies through innovation and passion.</p>
                        <div class="social-icons">
                            <a href="https://www.facebook.com/share/1B5f84cShC/" target="_blank" class="social-icon"><i class="bi bi-facebook"></i></a>
                            <a href="https://www.snapchat.com/add/updirahmaanak" target="_blank" class="social-icon">
    <i class="bi bi-snapchat"></i>
</a>
                            <a href="https://www.instagram.com/wll_ak97?igsh=Nm94ZjJiczYzdWFn" target="_blank"> <i class="bi bi-instagram"></i></a>
                            <a href="https://www.linkedin.com/in/abdi-rahmaan-ak-066553388" target="_blank" class="social-icon">
        <i class="bi bi-linkedin"></i>
    </a>
                        </div>
                    </div>
                    <div class="col-lg-2 col-6 ms-lg-auto">
                        <h5>Quick Links</h5>
                        <a href="#features" class="footer-link">Features</a>
                        <a href="Login.aspx" class="footer-link">Admin Login</a>
                        <a href="RequestAcademy.aspx" class="footer-link">Join Us</a>
                    </div>
                    <div class="col-lg-3">
                        <h5>Contact</h5>
                        <p class="small mb-2"><i class="bi bi-geo-alt me-2"></i> Mogadishu, Somalia</p>
                        <p class="small mb-2"><i class="bi bi-envelope me-2"></i> akheshuu@gmail.com</p>
                        <p class="small"><i class="bi bi-phone me-2"></i> +252 615439897</p>
                    </div>
                </div>
                <hr style="border-color: var(--glass-border); margin: 50px 0 30px;" />
                <div class="text-center small" style="color: rgba(255,255,255,0.4);">
                    &copy; <%= DateTime.Now.Year %> Academy Managment System. Digitizing Excellence.
                </div>
            </div>
        </footer>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>