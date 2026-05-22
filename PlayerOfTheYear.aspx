<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PlayerOfTheYear.aspx.cs" Inherits="FootballAcademy.PlayerOfTheYear" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>POTY | Player of the Year</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        /* Light Design - Blue & White */
        body { 
            background-color: #f8f9fa; /* Caddaan xogaa daciif ah */
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; 
            color: #333; /* Qoraalka guud waa madow */
        }

        .hero-section {
            background: linear-gradient(135deg, #0A2540 0%, #1E40AF 100%); 
            padding: 50px 0;
            color: #fff;
            margin-bottom: 30px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        .trophy-glow {
            font-size: 3.5rem;
            color: #ffc107; /* Gold Trophy */
            filter: drop-shadow(0 0 10px rgba(255, 193, 7, 0.5));
        }

        .poty-card {
            background: #ffffff;
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.05);
        }

        .card-header {
            background-color: #fff;
            border-bottom: 1px solid #eee;
            padding: 20px;
        }

        /* Rank Badges - Blue/White Theme */
        .rank-badge {
            width: 38px;
            height: 38px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            font-weight: bold;
            font-size: 1rem;
        }
        .gold { background: #ffc107; color: #000; }
        .silver { background: #dee2e6; color: #000; }
        .bronze { background: #cd7f32; color: #fff; }
        .rank-default { background: #007bff; color: #fff; }

        /* Table Styling */
        .table { color: #333; }
        .table thead {
            background-color: #f1f4f9;
            color: #0056b3;
            text-transform: uppercase;
            font-size: 0.85rem;
        }
        
        .player-name {
            color: #0056b3;
            font-weight: 600;
        }

        .stat-box {
            background: #f1f4f9;
            border-radius: 10px;
            padding: 8px 15px;
            text-align: center;
            min-width: 70px;
            border: 1px solid #dee2e6;
        }

        .stat-label {
            font-size: 0.7rem;
            color: #6c757d;
            display: block;
        }

        .stat-value {
            font-weight: bold;
            color: #333;
        }

        .btn-back {
            border: 1px solid rgba(255,255,255,0.5);
            color: #fff;
        }
        .btn-back:hover {
            background: #fff;
            color: #007bff;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="hero-section text-center">
            <div class="container">
                <i class="bi bi-trophy-fill trophy-glow mb-2 d-block"></i>
                <h2 class="fw-bold">PLAYER OF THE YEAR</h2>
                <p class="opacity-75">Elite Academy Season Rankings <%= DateTime.Now.Year %></p>
                <a href="AcademyDashboard.aspx" class="btn btn-sm btn-back rounded-pill px-4">
                    <i class="bi bi-house-door me-2"></i>Back to Dashboard
                </a>
            </div>
        </div>

        <div class="container mb-5">
            <div class="row justify-content-center">
                <div class="col-lg-11">
                    <div class="card poty-card">
                        <div class="card-header d-flex align-items-center justify-content-between">
                            <h5 class="mb-0 fw-bold text-primary">
                                <i class="bi bi-graph-up-arrow me-2"></i>Performance Leaderboard
                            </h5>
                        </div>
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <asp:GridView ID="gvPOTY" runat="server" AutoGenerateColumns="False" 
                                    CssClass="table table-hover align-middle mb-0" GridLines="None">
                                    <Columns>
                                        <asp:TemplateField HeaderText="Rank">
                                            <ItemTemplate>
                                                <div class="ps-4 py-3">
                                                    <div class='<%# GetRankClass(Container.DataItemIndex) %>'>
                                                        <%# Container.DataItemIndex + 1 %>
                                                    </div>
                                                </div>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        
                                        <asp:TemplateField HeaderText="Player">
                                            <ItemTemplate>
                                                <div>
                                                    <div class="player-name fs-5"><%# Eval("FullName") %></div>
                                                    <small class="text-muted">Academy Member</small>
                                                </div>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="POTM Wins">
                                            <ItemTemplate>
                                                <span class="badge bg-primary rounded-pill px-3">
                                                    <i class="bi bi-star-fill me-1"></i> <%# Eval("POTMWins") %> Monthly Wins
                                                </span>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Season Stats">
                                            <ItemTemplate>
                                                <div class="d-flex gap-2">
                                                    <div class="stat-box">
                                                        <span class="stat-label">GOALS</span>
                                                        <span class="stat-value"><%# Eval("TotalGoals") %></span>
                                                    </div>
                                                    <div class="stat-box">
                                                        <span class="stat-label">ASSISTS</span>
                                                        <span class="stat-value"><%# Eval("TotalAssists") %></span>
                                                    </div>
                                                </div>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                    <EmptyDataTemplate>
                                        <div class="text-center p-5 text-muted">
                                            <i class="bi bi-folder-x fs-1 opacity-50"></i>
                                            <p class="mt-2">No player rankings found for this season.</p>
                                        </div>
                                    </EmptyDataTemplate>
                                </asp:GridView>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>