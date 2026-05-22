<%@ Page Language="C#" AutoEventWireup="true" Async="true" CodeBehind="PlayerNotifications.aspx.cs" Inherits="FootballAcademy.PlayerNotifications" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Player Notifications | Academy Pro</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet" />

    <style>
        body { background-color: #f4f7fa; font-family: 'Inter', sans-serif; color: #333; }
        .card { border-radius: 12px; border: none; }
        
        .main-header {
            background: linear-gradient(135deg, #0d6efd 0%, #003d99 100%);
            padding: 2rem; border-radius: 12px; color: white; margin-bottom: 2rem;
            box-shadow: 0 4px 15px rgba(13, 110, 253, 0.2);
        }

        /* Responsive fixes */
        @media (max-width: 768px) {
            .main-header {
                padding: 1.5rem;
                flex-direction: column;
                text-align: center;
                gap: 15px;
            }
            .main-header .btn {
                width: 100%;
            }
            body { padding: 0 10px; }
            .container { padding-top: 1.5rem !important; }
        }

        .form-label { font-weight: 600; color: #495057; font-size: 0.9rem; }
        .btn-send { background: #0d6efd; border: none; padding: 1rem; border-radius: 8px; font-size: 1.1rem; transition: all 0.3s; }
        .btn-send:hover { background: #0056b3; transform: translateY(-2px); }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container py-3 py-md-5">
            <div class="main-header d-flex justify-content-between align-items-center shadow-sm">
                <div>
                    <h2 class="fw-bold mb-1"><i class="bi bi-megaphone-fill me-2"></i> Player Notifications</h2>
                    <p class="mb-0 opacity-75">Broadcast training and match updates to your players via email.</p>
                </div>
                <asp:LinkButton ID="btnBackHome" runat="server" CssClass="btn btn-light shadow-sm fw-600 px-4" OnClick="btnBackHome_Click">
                    <i class="bi bi-arrow-left-circle me-1"></i> Dashboard
                </asp:LinkButton>
            </div>

            <div class="row g-4 justify-content-center">
                <div class="col-12 col-lg-10">
                    <div class="card shadow-sm p-3 p-md-4">
                        <h5 class="fw-bold mb-4 text-dark border-bottom pb-2">
                            <i class="bi bi-envelope-plus me-2 text-primary"></i>Compose Broadcast
                        </h5>
                        
                        <div class="row g-3">
                            <div class="col-12 col-md-6">
                                <label class="form-label">Target Academy</label>
                                <asp:DropDownList ID="ddlAcademy" runat="server" CssClass="form-select"></asp:DropDownList>
                            </div>
                            <div class="col-12 col-md-6">
                                <label class="form-label">Notification Category</label>
                               <asp:DropDownList ID="ddlType" runat="server" CssClass="form-select">
                               <asp:ListItem Value="Match">Match Day</asp:ListItem>
                               <asp:ListItem Value="Training">Training Session</asp:ListItem>
                               </asp:DropDownList>
                            </div>
                            <div class="col-12">
                                <label class="form-label">Email Subject</label>
                                <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="e.g. Important Match This Friday"></asp:TextBox>
                            </div>
                            <div class="col-12">
                                <label class="form-label">Message Content</label>
                                <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="6" CssClass="form-control" 
                                    placeholder="Write the details here (Time, Venue, etc.)..."></asp:TextBox>
                            </div>
                            <div class="col-12 mt-4">
                                <asp:Button ID="btnSendBulk" runat="server" Text="🚀 Broadcast to All Players" 
                                    CssClass="btn btn-primary btn-send w-100 fw-bold shadow-sm" OnClick="btnSendBulk_Click" />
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