<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SuperAdmin.aspx.cs" Inherits="FootballAcademy.SuperAdmin" %>

<!DOCTYPE html>
<html lang="so">
<head runat="server">
    <title>Super Admin | Control Panel</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        :root { 
            --side-bg: #0056b3; 
            --content-bg: #f8fafc; 
            --nav-hover: #004494;
        }
        body { background-color: var(--content-bg); font-family: 'Segoe UI', sans-serif; overflow-x: hidden; }
        
        .sidebar { 
            width: 280px; height: 100vh; background: linear-gradient(135deg, #0A2540 0%, #1E40AF 100%); 
            position: fixed; color: white; padding: 20px; z-index: 1000; 
            transition: 0.3s; left: 0;
          
        }
        .main-content { margin-left: 280px; padding: 20px; transition: 0.3s; }

        .text-gradient-blue {
            background: linear-gradient(135deg, #0A2540 0%, #1E40AF 100%);
            -webkit-background-clip: text; /* Waxay ku koobaysaa midabka qoraalka kaliya */
            -webkit-text-fill-color: transparent; /* Waxay qoraalkii asalka ahaa ka dhigaysaa mid hufan */
            display: inline-block; /* Si uu u shaqeeyo background-ku */
        }

        @media (max-width: 992px) {
            .sidebar { left: -280px; }
            .sidebar.active { left: 0; }
            .main-content { margin-left: 0; padding: 15px; }
            .mobile-nav-toggle { display: block !important; }
        }

        .mobile-nav-toggle {
            display: none; position: fixed; top: 15px; right: 15px;
            z-index: 1100; background: var(--side-bg); color: white;
            border: none; border-radius: 5px; padding: 8px 12px;
        }

        .nav-link { color: rgba(255,255,255,0.8); margin-bottom: 8px; border-radius: 10px; padding: 12px; display: block; text-decoration: none; border: none; background: none; width: 100%; text-align: left; transition: 0.3s; cursor: pointer; }
        .nav-link:hover, .nav-link.active { background: var(--nav-hover); color: white; }
        
        .card { border-radius: 15px; border: none; box-shadow: 0 4px 15px rgba(0,0,0,0.05); margin-bottom: 20px; background: white; }
        /* Xalka border-start error-ka */
        .card-stat { border-left: 5px solid #0056b3; } 
        
        .chart-container { position: relative; height: 300px; width: 100%; }
        .table-responsive { border-radius: 15px; }
        .msg-unread { border-left: 5px solid #00f2ff !important; background: #f0f7ff !important; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="sm1" runat="server"></asp:ScriptManager>

        <button type="button" class="mobile-nav-toggle shadow" onclick="toggleSidebar()">
            <i class="bi bi-list"></i> Menu
        </button>

        <div class="sidebar shadow" id="sidebar">
            <div class="mb-4 text-center mt-3 mt-lg-0">
                <h4 class="fw-bold text-white"><i class="bi bi-shield-lock"></i> SUPER ADMIN</h4>
                <hr class="text-white opacity-25" />
            </div>
            <nav class="nav flex-column">
                <asp:LinkButton ID="btnShowDash" runat="server" CssClass="nav-link" OnClick="btnShowDash_Click"><i class="bi bi-speedometer2 me-2"></i> Dashboard</asp:LinkButton>
                <asp:LinkButton ID="btnShowReg" runat="server" CssClass="nav-link" OnClick="btnShowReg_Click"><i class="bi bi-plus-circle me-2"></i> Register Academy</asp:LinkButton>
                <asp:LinkButton ID="btnShowAll" runat="server" CssClass="nav-link" OnClick="btnShowAll_Click"><i class="bi bi-building-gear me-2"></i> Manage Academies</asp:LinkButton>
              
                <asp:LinkButton ID="btnAcademyNotifications" runat="server" CssClass="nav-link" OnClick="btnAcademyNotifications_Click"><i class="bi bi-envelope-at-fill me-2"></i> Academy Broadcast</asp:LinkButton>
                <a href="AdminMessages.aspx" class="nav-link position-relative">
                    <i class="bi bi-chat-dots-fill"></i> 
                    <span>Academy Communications</span>
                    <asp:Literal ID="litUnreadCount" runat="server"></asp:Literal>
                </a>
    <a href="AdminSecurity.aspx" class="nav-link position-relative">
        <i class="bi bi-shield-lock-fill"></i>
        <span>Change password</span>
               
    </a>
           <a href="PendingRequests.aspx" class="nav-link position-relative d-flex align-items-center">
    <i class="bi bi-chat-dots-fill fs-4 me-2"></i> 
    <span>Academy Requests</span>
    <asp:Literal ID="Literal1" runat="server"></asp:Literal>
</a>
     <asp:LinkButton ID="btnExit" runat="server" CssClass="nav-link text-white" OnClick="btnExit_Click"><i class="bi bi-box-arrow-right me-2"></i> Logout</asp:LinkButton>

               
            </nav>
        </div>

        <div class="main-content">
            <asp:Panel ID="pnlDashboard" runat="server">
                <div class="text-gradient-blue">
                <h2 class="fw-bold mb-4 pt-4 pt-lg-0" >System Overview</h2>
                    </div>
                <div class="row g-4 mb-4">
                    <div class="col-12 col-md-6 col-lg-4">
                        <div class="card p-4 card-stat h-100">
                            <h6 class="text-muted fw-bold">Total Registered Academies</h6>
                            <h1 class="fw-bold mb-0 text-primary"><asp:Literal ID="litTotalAc" runat="server">0</asp:Literal></h1>
                        </div>
                    </div>
                </div>

                <div class="row g-4">
                    <div class="col-12 col-xl-8">
                        <div class="card p-3 p-md-4">
                            <h6 class="fw-bold text-secondary mb-3">Player Distribution</h6>
                            <div class="chart-container">
                                <canvas id="academyBarChart"></canvas>
                            </div>
                        </div>
                    </div>
                    <div class="col-12 col-xl-4">
                        <div class="card p-3 p-md-4">
                            <h6 class="fw-bold text-secondary mb-3">Activity Share</h6>
                            <div class="chart-container">
                                <canvas id="activityPieChart"></canvas>
                            </div>
                        </div>
                    </div>
                </div>
            </asp:Panel>

            <asp:Panel ID="pnlRegistration" runat="server" Visible="false">
                <h2 class="fw-bold mb-4 text-primary pt-4 pt-lg-0">Academy Onboarding</h2>
                <div class="card p-3 p-md-5 shadow-sm border-0 mx-auto" style="max-width: 800px;">
                    <div class="row g-3">
                        <div class="col-12 col-md-6"><label class="fw-bold">Academy Name</label><asp:TextBox ID="txtAcName" runat="server" CssClass="form-control"></asp:TextBox></div>
                        <div class="col-12 col-md-6"><label class="fw-bold">Academy Logo</label><asp:FileUpload ID="fuLogo" runat="server" CssClass="form-control" /></div>
                        <div class="col-12"><label class="fw-bold text-primary">Academy Email</label><asp:TextBox ID="txtAcEmail" runat="server" CssClass="form-control" placeholder="example@gmail.com"></asp:TextBox></div>
                        <div class="col-12 col-md-6"><label class="fw-bold">System Username</label><asp:TextBox ID="txtAcUser" runat="server" CssClass="form-control"></asp:TextBox></div>
                        <div class="col-12 col-md-6"><label class="fw-bold">System Password</label><asp:TextBox ID="txtAcPass" runat="server" CssClass="form-control"></asp:TextBox></div>
                        <div class="col-12 mt-4">
                            <asp:Button ID="btnSave" runat="server" Text="Register & Create Profile" CssClass="btn btn-primary w-100 fw-bold py-3 shadow" OnClick="btnSave_Click" style="background-color:#0056b3; border:none;" />
                        </div>
                    </div>
                </div>
            </asp:Panel>

            <asp:Panel ID="pnlViewAll" runat="server" Visible="false">
                <h2 class="fw-bold mb-4 text-primary pt-4 pt-lg-0">Manage Academies</h2>
                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <div class="card p-0 shadow-sm border-0 overflow-hidden">
                            <div class="table-responsive">
                                <asp:GridView ID="gvAcademies" runat="server" AutoGenerateColumns="False" 
                                    CssClass="table table-hover align-middle mb-0" DataKeyNames="AcademyID" 
                                    OnRowCommand="gvAcademies_RowCommand" OnRowDeleting="gvAcademies_RowDeleting">
                                    <Columns>
                                        <asp:BoundField DataField="AcademyName" HeaderText="Academy" ItemStyle-CssClass="fw-bold" />
                                        <asp:BoundField DataField="AcademyEmail" HeaderText="Email" ItemStyle-CssClass="d-none d-md-table-cell" HeaderStyle-CssClass="d-none d-md-table-cell" />
                                        <asp:TemplateField HeaderText="Status">
                                            <ItemTemplate>
                                                <span class='<%# Convert.ToBoolean(Eval("IsActive")) ? "badge bg-success" : "badge bg-danger" %>'>
                                                    <%# Convert.ToBoolean(Eval("IsActive")) ? "ACTIVE" : "STOPPED" %>
                                                </span>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Actions">
                                            <ItemTemplate>
                                                <div class="d-flex gap-2">
                                                    <asp:LinkButton ID="btnToggle" runat="server" CommandName="ToggleStatus" CommandArgument='<%# Eval("AcademyID") %>' CssClass="btn btn-sm btn-warning"><i class="bi bi-power"></i></asp:LinkButton>
                                                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteAcademy" CommandArgument='<%# Eval("AcademyID") %>' CssClass="btn btn-sm btn-danger" OnClientClick="return confirmDelete(this);"><i class="bi bi-trash"></i></asp:LinkButton>
                                                </div>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </asp:Panel>

            <asp:Panel ID="pnlAccess" runat="server" Visible="false">
                <h2 class="fw-bold mb-4 text-dark pt-4 pt-lg-0">Access Credentials</h2>
                <div class="card p-0 shadow-sm border-0 overflow-hidden">
                    <div class="table-responsive">
                        <asp:GridView ID="gvCredentials" runat="server" AutoGenerateColumns="False" CssClass="table table-striped align-middle mb-0">
                            <Columns>
                                <asp:BoundField DataField="AcademyName" HeaderText="Academy" />
                                <asp:BoundField DataField="Username" HeaderText="User" ItemStyle-CssClass="text-primary fw-bold" />
                                <asp:BoundField DataField="Password" HeaderText="Pass" />
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </asp:Panel>

            <div class="mt-4">
                <asp:Repeater ID="rptAdminInbox" runat="server">
                    <ItemTemplate>
                        <div class='card p-3 mb-2 <%# Eval("IsRead").ToString() == "0" ? "msg-unread" : "bg-white opacity-75" %>'>
                            <div class="d-flex justify-content-between align-items-center">
                                <span class="badge bg-primary clickable-name" onclick="showMessageAdmin('<%# Eval("SenderName") %>', '<%# Eval("Subject") %>', '<%# Eval("MessageBody").ToString().Replace("'","\\'") %>', '<%# Eval("MessageID") %>')">
                                    <%# Eval("SenderName") %>
                                </span>
                                <%# Eval("IsRead").ToString() == "0" ? "<span class='badge bg-danger'>NEW</span>" : "" %>
                                <small class="text-secondary"><%# Eval("SentDate", "{0:dd MMM HH:mm}") %></small>
                            </div>
                            <h6 class="mt-2 fw-bold"><%# Eval("Subject") %></h6>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

        <script>
            function toggleSidebar() { document.getElementById('sidebar').classList.toggle('active'); }
            
            function showMessageAdmin(sender, subject, body, msgId) {
                Swal.fire({
                    title: sender,
                    html: `<div style="text-align:left;"><b>Subject:</b> ${subject}<br><br><b>Message:</b><br>${body}</div>`,
                    confirmButtonColor: '#0056b3',
                    confirmButtonText: 'Xir'
                }).then(() => { __doPostBack('MarkAsRead', msgId); });
            }

            function confirmDelete(btn) {
                if (btn.dataset.confirmed) return true;
                Swal.fire({
                    title: 'Ma hubtaa?',
                    text: "Academy-ga iyo dhammaan xogtiisa waa la tirtirayaa!",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#d33',
                    confirmButtonText: 'Haa, tirtir!'
                }).then((result) => { if (result.isConfirmed) { btn.dataset.confirmed = true; btn.click(); } });
                return false;
            }

            function initCharts() {
                const acLabels = [<%= AcademyLabels %>];
                const acData = [<%= AcademyDataCount %>];
                if (document.getElementById('academyBarChart')) {
                    new Chart(document.getElementById('academyBarChart'), {
                        type: 'bar',
                        data: { labels: acLabels, datasets: [{ label: 'Players', data: acData, backgroundColor: '#0056b3' }] },
                        options: { maintainAspectRatio: false }
                    });
                }
                if (document.getElementById('activityPieChart')) {
                    new Chart(document.getElementById('activityPieChart'), {
                        type: 'doughnut',
                        data: { labels: acLabels, datasets: [{ data: acData, backgroundColor: ['#0056b3', '#007bff', '#fbbf24', '#f87171', '#34d399'] }] },
                        options: { maintainAspectRatio: false }
                    });
                }
            }
            document.addEventListener("DOMContentLoaded", initCharts);
        </script>
    </form>
</body>
</html>