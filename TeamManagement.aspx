<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TeamManagement.aspx.cs" Inherits="FootballAcademy.TeamManagement" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Team Management | Academy Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
       <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        body { background: #f0f2f5; font-family: 'Inter', sans-serif; }
        .glass-card { background: white; border-radius: 20px; border: none; box-shadow: 0 10px 30px rgba(0,0,0,0.05); }
        
        /* Navigation Responsive */
        .nav-pills { overflow-x: auto; flex-wrap: nowrap; white-space: nowrap; -webkit-overflow-scrolling: touch; }
        .nav-pills .nav-link { color: #555; font-weight: 600; border-radius: 50px; padding: 10px 20px; transition: 0.3s; font-size: 0.9rem; }
        .nav-pills .nav-link.active { background: #0d6efd; box-shadow: 0 4px 15px rgba(13, 110, 253, 0.3); }
        
        @media (min-width: 768px) {
            .nav-pills .nav-link { padding: 10px 25px; font-size: 1rem; }
        }

        .stat-badge { font-size: 0.75rem; padding: 4px 10px; border-radius: 10px; }
        .player-card:hover { transform: translateY(-5px); transition: 0.3s; }
        .rank-1 { background: linear-gradient(45deg, #ffd700, #ffa500); color: white; }
        .result-badge { width: 35px; height: 35px; display: inline-flex; align-items: center; justify-content: center; border-radius: 8px; font-weight: bold; }
        
        /* Table spacing for mobile */
        .table > :not(caption) > * > * { padding: 1rem 0.5rem; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="sm1" runat="server"></asp:ScriptManager>
        <div class="container py-4 py-md-5">
            
            <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center mb-4 gap-3">
                <div>
                    <h2 class="fw-bold text-dark mb-1"><i class="bi bi-diagram-3-fill text-primary me-2"></i>Team Management</h2>
                    <p class="text-muted mb-0">Manage match results, player stats and monthly awards.</p>
                </div>
                <a href="AcademyDashboard.aspx" class="btn btn-white shadow-sm rounded-pill px-4 align-self-start align-self-md-center">
                    <i class="bi bi-house-door me-1"></i> Dashboard
                </a>
            </div>

            <div class="mb-4">
                <ul class="nav nav-pills bg-white p-2 rounded-pill shadow-sm d-inline-flex mw-100" id="pills-tab" role="tablist">
                    <li class="nav-item">
                        <button class="nav-link active" id="tab-results-btn" data-bs-toggle="pill" data-bs-target="#view-results" type="button">New Match</button>
                    </li>
                    <li class="nav-item">
                        <button class="nav-link" id="tab-history-btn" data-bs-toggle="pill" data-bs-target="#view-history" type="button">History</button>
                    </li>
                    <li class="nav-item">
                        <button class="nav-link" id="tab-stats-btn" data-bs-toggle="pill" data-bs-target="#view-stats" type="button">Player Stats</button>
                    </li>
                    <li class="nav-item">
                        <button class="nav-link" id="tab-potm-btn" data-bs-toggle="pill" data-bs-target="#view-potm" type="button">POTM</button>
                    </li>
                </ul>
            </div>

            <div class="tab-content" id="pills-tabContent">
                <div class="tab-pane fade show active" id="view-results">
                    <div class="card glass-card p-3 p-md-4 text-nowrap overflow-hidden">
                        <h5 class="fw-bold mb-4 text-primary">Record New Match</h5>
                        <div class="row g-3 mb-4">
                            <div class="col-12 col-md-4">
                                <label class="small fw-bold text-muted">Opponent Team</label>
                                <asp:TextBox ID="txtOpponent" runat="server" CssClass="form-control rounded-3" placeholder="Team Name"></asp:TextBox>
                            </div>
                            <div class="col-6 col-md-2">
                                <label class="small fw-bold text-muted">Our Score</label>
                                <asp:TextBox ID="txtOurScore" runat="server" CssClass="form-control rounded-3 text-center fw-bold" TextMode="Number">0</asp:TextBox>
                            </div>
                            <div class="col-6 col-md-2">
                                <label class="small fw-bold text-muted">Opponent Score</label>
                                <asp:TextBox ID="txtOppScore" runat="server" CssClass="form-control rounded-3 text-center fw-bold" TextMode="Number">0</asp:TextBox>
                            </div>
                        </div>

                        <div class="table-responsive">
                            <asp:GridView ID="gvMatchPerformance" runat="server" AutoGenerateColumns="False" DataKeyNames="PlayerID" CssClass="table table-hover align-middle">
                                <Columns>
                                    <asp:BoundField DataField="ShirtNumber" HeaderText="#" ItemStyle-CssClass="fw-bold text-primary" />
                                    <asp:BoundField DataField="FullName" HeaderText="Player Name" />
                                    <asp:TemplateField HeaderText="Goals">
                                        <ItemTemplate><asp:TextBox ID="txtGoals" runat="server" Text="0" CssClass="form-control form-control-sm" style="max-width:70px" TextMode="Number"></asp:TextBox></ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Assists">
                                        <ItemTemplate><asp:TextBox ID="txtAssists" runat="server" Text="0" CssClass="form-control form-control-sm" style="max-width:70px" TextMode="Number"></asp:TextBox></ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Star">
                                        <ItemTemplate>
                                            <div class="form-check form-switch">
                                                <asp:CheckBox ID="chkMVP" runat="server" CssClass="form-check-input" />
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                        <asp:Button ID="btnSaveMatch" runat="server" Text="Save Match Statistics" CssClass="btn btn-primary btn-lg rounded-pill mt-4 w-100 shadow-sm" OnClick="btnSaveMatch_Click" />
                    </div>
                </div>

                <div class="tab-pane fade" id="view-history">
                    <div class="card glass-card p-3 p-md-4">
                        <h5 class="fw-bold mb-4 text-primary">All Match Results</h5>
                        <div class="table-responsive">
                            <asp:GridView ID="gvMatchHistory" runat="server" AutoGenerateColumns="False" CssClass="table align-middle text-nowrap">
                                <Columns>
                                    <asp:BoundField DataField="MatchDate" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" />
                                    <asp:BoundField DataField="OpponentName" HeaderText="Opponent" ItemStyle-CssClass="fw-bold" />
                                    <asp:TemplateField HeaderText="Score">
                                        <ItemTemplate>
                                            <span class="badge bg-light text-dark fs-6 px-3 border">
                                                <%# Eval("AcademyScore") %> - <%# Eval("OpponentScore") %>
                                            </span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Result">
                                        <ItemTemplate>
                                            <%# GetResultBadge(Eval("AcademyScore"), Eval("OpponentScore")) %>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </div>

                <div class="tab-pane fade" id="view-stats">
                    <div class="row g-3 g-md-4">
                        <asp:Repeater ID="rptPlayerStats" runat="server">
                            <ItemTemplate>
                                <div class="col-12 col-sm-6 col-md-4 col-lg-3">
                                    <div class="card glass-card player-card text-center p-3 h-100">
                                        <div class="display-6 fw-bold text-primary mb-1">#<%# Eval("ShirtNumber") %></div>
                                        <h6 class="fw-bold mb-3"><%# Eval("FullName") %></h6>
                                        <div class="d-flex justify-content-around border-top pt-2">
                                            <div class="text-center">
                                                <small class="text-muted d-block small">Goals</small>
                                                <span class="badge bg-success-subtle text-success stat-badge"><%# Eval("TotalGoals") %></span>
                                            </div>
                                            <div class="text-center">
                                                <small class="text-muted d-block small">Assists</small>
                                                <span class="badge bg-info-subtle text-info stat-badge"><%# Eval("TotalAssists") %></span>
                                            </div>
                                            <div class="text-center">
                                                <small class="text-muted d-block small">MVP</small>
                                                <span class="badge bg-warning-subtle text-warning stat-badge"><%# Eval("TotalMVP") %></span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>

                <div class="tab-pane fade" id="view-potm">
                    <div class="card glass-card border-0 overflow-hidden">
                        <div class="p-4 bg-dark text-white d-flex justify-content-between align-items-center">
                            <h4 class="mb-0 fw-bold fs-5"><i class="bi bi-star-fill text-warning me-2"></i>Top Players</h4>
                            <span class="badge bg-primary px-3 rounded-pill d-none d-sm-inline"><%= DateTime.Now.ToString("MMMM yyyy") %></span>
                        </div>
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <asp:GridView ID="gvPOTM" runat="server" AutoGenerateColumns="False" CssClass="table table-hover mb-0 align-middle text-nowrap">
                                    <Columns>
                                        <asp:TemplateField HeaderText="Rank">
                                            <ItemTemplate>
                                                <div class='<%# Container.DataItemIndex == 0 ? "rank-1 rounded-circle d-flex align-items-center justify-content-center shadow-sm" : "fw-bold text-muted ps-3" %>' 
                                                     style='<%# Container.DataItemIndex == 0 ? "width:35px; height:35px;" : "" %>'>
                                                    <%# Container.DataItemIndex + 1 %>
                                                </div>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="FullName" HeaderText="Player" ItemStyle-CssClass="fw-bold" />
                                        <asp:BoundField DataField="TotalGoals" HeaderText="G" />
                                        <asp:BoundField DataField="TotalAssists" HeaderText="A" />
                                        <asp:TemplateField HeaderText="Pts">
                                            <ItemTemplate>
                                                <span class="fw-bold text-primary"><%# Eval("PowerScore") %></span>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>