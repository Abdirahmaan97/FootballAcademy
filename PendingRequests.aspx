<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PendingRequests.aspx.cs" Inherits="FootballAcademy.PendingRequests" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Requests Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        /* Background-ka iyo Isha u roon */
        body { 
            background: linear-gradient(135deg, #0A2540 0%, #1E40AF 100%); 
            font-family: 'Poppins', sans-serif; 
            min-height: 100vh;
            margin: 0;
            padding: 20px 0;
        }

        .main-container { max-width: 1000px; margin: auto; }

        /* Card-ka iyo GridView-ga Light ka dhigay */
        .request-card { 
            background: #ffffff; 
            border-radius: 20px; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.3); 
            overflow: hidden; 
            border: none;
        }

        /* Responsive Table */
        .table-responsive { border: none; }
        .table { margin-bottom: 0; }
        .table thead { background: #f8fafc; border-bottom: 2px solid #edf2f7; }
        .table thead th { color: #475569; font-weight: 600; padding: 15px; border: none; }
        
        /* Logo Container */
        .logo-container { position: relative; width: 55px; height: 55px; flex-shrink: 0; }
        .academy-img { width: 55px; height: 55px; border-radius: 12px; object-fit: cover; border: 2px solid #f1f5f9; }
        
        .dl-icon { 
            position: absolute; bottom: -4px; right: -4px; 
            background: #128C7E; color: white; border-radius: 50%; 
            width: 20px; height: 20px; display: flex; align-items: center; 
            justify-content: center; font-size: 0.7rem; border: 2px solid white;
            text-decoration: none; transition: 0.3s;
        }
        .dl-icon:hover { background: #075E54; color: white; transform: scale(1.1); }

        /* Badhamada */
        .btn-approve { 
            background: #128C7E; color: white; border-radius: 10px; 
            padding: 8px 16px; border:none; font-weight: 500; 
            display: inline-flex; align-items: center; transition: 0.3s;
        }
        .btn-approve:hover { background: #075E54; color: white; box-shadow: 0 4px 12px rgba(18, 140, 126, 0.3); }

        /* Mobile Adjustments */
        @media (max-width: 768px) {
            .main-container { padding: 0 15px; }
            .fw-bold { font-size: 0.9rem; }
            .small { font-size: 0.75rem; }
            .btn-approve { padding: 6px 10px; font-size: 0.8rem; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container main-container">
            <div class="d-flex justify-content-between align-items-center mb-4 text-white">
                <h4 class="fw-bold mb-0">
                    <i class="bi bi-mailbox2 me-2"></i> Academy Requests
                </h4>
                <a href="SuperAdmin.aspx" class="btn btn-outline-light btn-sm rounded-pill px-3">
                    <i class="bi bi-arrow-left me-1"></i> Dashboard
                </a>
            </div>

            <div class="card request-card">
                <div class="table-responsive">
                    <asp:GridView ID="gvRequests" runat="server" CssClass="table align-middle" 
                        AutoGenerateColumns="False" GridLines="None" ShowHeaderWhenEmpty="true">
                        <Columns>
                            <asp:TemplateField HeaderText="Academy & Logo">
                                <ItemTemplate>
                                    <div class="d-flex align-items-center p-2">
                                        <div class="logo-container me-3">
                                            <img src='<%# ResolveUrl(Eval("LogoPath").ToString()) %>' class="academy-img" />
                                            <a href='<%# ResolveUrl(Eval("LogoPath").ToString()) %>' download='<%# Eval("AcademyName") + "_Logo" %>' class="dl-icon" title="Download Logo">
                                                <i class="bi bi-download"></i>
                                            </a>
                                        </div>
                                        <div>
                                            <div class="fw-bold text-dark text-truncate" style="max-width: 150px;"><%# Eval("AcademyName") %></div>
                                            <div class="text-muted small"><i class="bi bi-calendar3 me-1"></i><%# Eval("RequestDate", "{0:MMM dd}") %></div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Contact Info">
                                <ItemTemplate>
                                    <div class="small fw-semibold text-primary"><i class="bi bi-envelope me-1"></i><%# Eval("Email") %></div>
                                    <div class="small text-muted"><i class="bi bi-phone me-1"></i><%# Eval("Phone") %></div>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnApprove" runat="server" CssClass="btn-approve btn-sm" 
                                        OnClick="btnApprove_Click" CommandArgument='<%# Eval("RequestID") %>'>
                                        Approve <i class="bi bi-check2-all ms-1"></i>
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataTemplate>
                            <div class="text-center p-5 text-muted">
                                 <i class="bi bi-chat-left-dots display-1 opacity-10"></i>
                                 <p class="mt-3 fw-bold">Ma jiraan wax codsiyo ah hadda.</p>
                            </div>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </div>
            
            <div class="text-center mt-4 text-white-50 small">
                &copy; <%: DateTime.Now.Year %> Football Academy System
            </div>
        </div>
    </form>
</body>
</html>