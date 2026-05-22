<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AcademyDashboard.aspx.cs" Inherits="FootballAcademy.AcademyDashboard" %>
<!DOCTYPE html>
<html lang="so">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Academy Dashboard | Football System</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap');

        :root { 
            --navy: #0A2540;
            --royal-blue: #1E40AF;
            --sky-blue: #38BDF8;
            --pure-white: #FFFFFF;
            --gray-50: #F9FAFB;
            --gray-100: #F3F4F6;
            --gray-200: #E5E7EB;
            --sidebar-width: 260px;
        }

        body { 
            background-color: var(--gray-50); 
            font-family: 'Inter', sans-serif; 
            margin: 0; 
            overflow-x: hidden;
        }
        
        /* SIDEBAR - Login Theme Blue */
        .sidebar { 
            width: var(--sidebar-width); 
            height: 100vh; 
            background: linear-gradient(180deg, var(--navy) 0%, var(--royal-blue) 100%); 
            position: fixed; 
            color: rgba(255,255,255,0.8); 
            padding: 20px; 
            z-index: 1100; 
            overflow-y: auto;
            transition: all 0.3s ease;
        }

        .sidebar::-webkit-scrollbar { width: 4px; }
        .sidebar::-webkit-scrollbar-thumb { background: rgba(255,255,255,0.2); border-radius: 10px; }

        .main-content { margin-left: var(--sidebar-width); padding: 30px; min-height: 100vh; transition: all 0.3s; }
        
        #mobile-toggle { display: none; cursor: pointer; background: white; border: 1px solid var(--gray-200); }

        @media (max-width: 992px) {
            .sidebar { margin-left: calc(-1 * var(--sidebar-width)); }
            .sidebar.active { margin-left: 0; }
            .main-content { margin-left: 0; padding: 15px; }
            #mobile-toggle { display: block; }
        }

        .academy-logo { 
            width: 65px; height: 65px; 
            border-radius: 14px; 
            background: var(--pure-white);
            padding: 5px;
            box-shadow: 0 8px 15px rgba(0,0,0,0.1);
        }

        .sidebar-title { 
            font-size: 0.65rem; 
            text-transform: uppercase; 
            color: var(--sky-blue); 
            font-weight: 700; 
            margin: 25px 0 10px 10px; 
            letter-spacing: 1.5px;
            opacity: 0.8;
        }

        .nav-link { 
            color: rgba(255,255,255,0.7); 
            padding: 12px 15px; 
            margin-bottom: 4px; 
            border-radius: 12px; 
            font-size: 0.9rem; 
            font-weight: 500;
            display: flex; 
            align-items: center; 
            transition: 0.3s; 
        }
        .nav-link i { margin-right: 12px; font-size: 1.1rem; }
        .nav-link:hover, .nav-link.active { 
            background: rgba(255, 255, 255, 0.1); 
            color: #fff; 
            transform: translateX(5px);
        }

        /* PREMIUM CARDS - White & Clean */
        .premium-card {
            background: var(--pure-white);
            border: 1px solid var(--gray-200);
            border-radius: 20px;
            padding: 25px;
            box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
        }
        .premium-card:hover { transform: translateY(-5px); box-shadow: 0 10px 20px rgba(0,0,0,0.08); }

        .card-icon {
            width: 55px; height: 55px;
            border-radius: 12px;
            display: flex;
            align-items: center; justify-content: center;
            font-size: 1.4rem;
            margin-right: 20px;
        }
        .icon-blue { background: #EBF5FF; color: var(--royal-blue); }
        .icon-green { background: #ECFDF5; color: #10B981; }
        .icon-orange { background: #FFF7ED; color: #F59E0B; }

        .stat-value { font-size: 1.8rem; font-weight: 800; color: var(--navy); margin: 0; }
        .stat-label { font-size: 0.75rem; color: #64748B; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px; }

        /* CHARTS SECTION */
        .chart-box { 
            background: white; 
            border-radius: 20px; 
            padding: 25px; 
            border: 1px solid var(--gray-200);
            box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05);
            height: 400px;
        }

        /* REGISTER LINKS */
        .reg-link { 
            font-size: 0.85rem; padding: 12px 15px; border-radius: 10px; 
            margin-bottom: 8px; display: flex; align-items: center; font-weight: 600;
            transition: 0.3s; text-decoration: none;
        }
        .reg-p { color: #fff; background: rgba(255,255,255,0.08); border: 1px solid rgba(255,255,255,0.1); }
        .reg-link:hover { background: var(--sky-blue); color: var(--navy); }

        .sidebar-overlay { display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(10, 37, 64, 0.4); z-index: 1050; backdrop-filter: blur(4px); }
        .sidebar-overlay.active { display: block; }
        
        .date-badge {
            background: var(--pure-white);
            padding: 8px 16px;
            border-radius: 12px;
            border: 1px solid var(--gray-200);
            font-weight: 600;
            color: var(--navy);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="sidebar-overlay" id="overlay"></div>

        <div class="sidebar" id="sidebar">
            <div class="text-center mb-4">
                <asp:Image ID="imgAcademyLogo" runat="server" CssClass="academy-logo" ImageUrl="~/Images/default-logo.png" />
                <h6 class="mt-3 text-white fw-bold small"><asp:Literal ID="litAcademyName" runat="server"></asp:Literal></h6>
            </div>
            
            <nav>
                <a class="nav-link active" href="AcademyDashboard.aspx"><i class="bi bi-grid-fill"></i> Overview</a>
                
                <div class="sidebar-title">Management</div>
                <a href="TeamManagement.aspx" class="nav-link"><i class="bi bi-shield-shaded"></i> Team Management</a>
                <a href="ManagePlayers.aspx" class="nav-link"><i class="bi bi-people-fill"></i> Manage Players</a>
                <a href="ManageCoaches.aspx" class="nav-link"><i class="bi bi-person-badge-fill"></i> Manage Coaches</a>
                <a href="ManageStaff.aspx" class="nav-link"><i class="bi bi-person-workspace"></i> Manage Staff</a>
                <a href="Reports.aspx" class="nav-link"><i class="bi bi-bar-chart-steps"></i> Reports</a>
                <a href="linupnotfication.aspx" class="nav-link"><i class="bi bi-megaphone-fill"></i> Lineups</a>
                <div class="sidebar-title">Operations</div>
                <a href="InjuryRegistration.aspx" class="nav-link"><i class="bi bi-bandaid-fill"></i> Injuries</a>
                <a href="Attendance.aspx" class="nav-link"><i class="bi bi-calendar-check-fill"></i> Attendance</a>
                <asp:LinkButton ID="btnAcademySupport" runat="server" CssClass="nav-link" OnClick="btnAcademySupport_Click"><i class="bi bi-envelope-at-fill"></i> Support</asp:LinkButton>
<asp:HyperLink ID="lnkForgetPass" runat="server" NavigateUrl="Forgetpassword.aspx" CssClass="nav-link">
    <i class="bi bi-key-fill"></i> Reset Password
</asp:HyperLink>
                <a href="PlayerOfTheYear.aspx" class="nav-link sidebar-link py-3 px-4 d-flex align-items-center">
    <i class="bi bi-trophy me-3 fs-5"></i>
    <span class="fw-medium">View Player of the Year</span>
</a>

                
                <div class="sidebar-title">Quick Registration</div>
                <a href="Players.aspx" class="reg-link reg-p"><i class="bi bi-person-plus-fill me-2"></i> Register Player</a>
                <a href="Coaches.aspx" class="reg-link reg-p"><i class="bi bi-plus-square-fill me-2"></i> Register Coach</a>
                <a href="Staff.aspx" class="reg-link reg-p"><i class="bi bi-person-vcard-fill me-2"></i> Register Staff</a>

                <hr class="mt-4" style="border-color: rgba(255,255,255,0.1);">
                <asp:LinkButton ID="btnLogout" runat="server" CssClass="nav-link text-white border-0 bg-transparent" OnClick="btnLogout_Click">
                    <i class="bi bi-power"></i> Logout
                </asp:LinkButton>
            </nav>
        </div>

        <div class="main-content">
            <div class="d-flex justify-content-between align-items-center mb-5">
                <div>
                    <button type="button" id="mobile-toggle" class="btn btn-sm shadow-sm me-3 d-lg-none">
                        <i class="bi bi-list fs-4"></i>
                    </button>
                    <h3 class="fw-bold text-navy m-0" style="color: var(--navy);">Dashboard</h3>
                    <p class="text-muted small m-0">Football Academy Professional System</p>
                </div>
                <div class="date-badge d-none d-sm-block">
                    <i class="bi bi-calendar3 me-2 text-primary"></i> 
                    <span><%= DateTime.Now.ToString("dd MMM yyyy") %></span>
                </div>
            </div>

            <div class="row g-4 mb-5">
                <div class="col-12 col-md-4">
                    <div class="premium-card">
                        <div class="card-icon icon-blue"><i class="bi bi-people"></i></div>
                        <div>
                            <p class="stat-label">Total Players</p>
                            <h2 class="stat-value"><asp:Literal ID="litPlayerCount" runat="server"></asp:Literal></h2>
                        </div>
                    </div>
                </div>
                <div class="col-12 col-md-4">
                    <div class="premium-card">
                        <div class="card-icon icon-green"><i class="bi bi-person-badge"></i></div>
                        <div>
                            <p class="stat-label">Active Coaches</p>
                            <h2 class="stat-value"><asp:Literal ID="litCoachCount" runat="server"></asp:Literal></h2>
                        </div>
                    </div>
                </div>
                <div class="col-12 col-md-4">
                    <div class="premium-card">
                        <div class="card-icon icon-orange"><i class="bi bi-briefcase"></i></div>
                        <div>
                            <p class="stat-label">Total Staff</p>
                            <h2 class="stat-value"><asp:Literal ID="litStaffCount" runat="server"></asp:Literal></h2>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row g-4">
                <div class="col-12 col-xl-8">
                    <div class="chart-box">
                        <h6 class="fw-bold mb-4" style="color: var(--navy);">MEMBER DISTRIBUTION</h6>
                        <canvas id="barChart"></canvas>
                    </div>
                </div>
                <div class="col-12 col-xl-4">
                    <div class="chart-box">
                        <h6 class="fw-bold mb-4" style="color: var(--navy);">COMPOSITION</h6>
                        <canvas id="pieChart"></canvas>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Sidebar Toggle
        const mobileToggle = document.getElementById('mobile-toggle');
        const sidebar = document.getElementById('sidebar');
        const overlay = document.getElementById('overlay');

        if (mobileToggle) {
            mobileToggle.onclick = () => { sidebar.classList.toggle('active'); overlay.classList.toggle('active'); };
            overlay.onclick = () => { sidebar.classList.remove('active'); overlay.classList.remove('active'); };
        }

        // Charts Config
        const pData = <%= PlayerCount %>;
        const cData = <%= CoachCount %>;
        const sData = <%= StaffCount %>;

        const colors = ['#1E40AF', '#10B981', '#F59E0B'];

        // Bar Chart
        new Chart(document.getElementById('barChart'), {
            type: 'bar',
            data: {
                labels: ['Players', 'Coaches', 'Staff'],
                datasets: [{
                    label: 'Count',
                    data: [pData, cData, sData],
                    backgroundColor: colors,
                    borderRadius: 8,
                    barThickness: 40
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: { legend: { display: false } },
                scales: { y: { beginAtZero: true, grid: { display: false } }, x: { grid: { display: false } } }
            }
        });

        // Pie Chart
        new Chart(document.getElementById('pieChart'), {
            type: 'doughnut',
            data: {
                labels: ['Players', 'Coaches', 'Staff'],
                datasets: [{
                    data: [pData, cData, sData],
                    backgroundColor: colors,
                    borderWidth: 0,
                    hoverOffset: 15
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: '70%',
                plugins: { legend: { position: 'bottom', labels: { usePointStyle: true, padding: 20 } } }
            }
        });
    </script>
</body>
</html>