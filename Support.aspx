<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Support.aspx.cs" Inherits="FootballAcademy.Support" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Academy Support</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        :root {
            --primary-blue: #0056b3;
            --light-blue: #e7f1ff;
            --accent-blue: #007bff;
        }
        body { 
            background-color: #f4f7f6; 
            color: #333; 
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; 
        }
        .header-section {
            background: white;
            padding: 20px 0;
            border-bottom: 1px solid #dee2e6;
            margin-bottom: 30px;
        }
        .msg-card { 
            background: white; 
            border: none; 
            border-radius: 12px; 
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            transition: 0.3s; 
        }
        .msg-admin { 
            border-left: 5px solid var(--accent-blue); 
            background: #f8fbff; 
        }
        .msg-me { 
            border-left: 5px solid #6c757d; 
        }
        .form-control { 
            background: #fff !important; 
            border: 1px solid #ced4da !important; 
            color: #333 !important; 
            border-radius: 8px;
            padding: 12px;
        }
        .form-control:focus {
            border-color: var(--accent-blue) !important;
            box-shadow: 0 0 0 0.25rem rgba(0, 123, 255, 0.25);
        }
        .btn-primary-custom {
            background-color: var(--primary-blue);
            border: none;
            padding: 12px;
            border-radius: 8px;
            color: white;
            transition: 0.3s;
        }
        .btn-primary-custom:hover {
            background-color: #004494;
            color: white;
        }
        .btn-back {
            background-color: #fff;
            border: 1px solid #dee2e6;
            color: #555;
            font-weight: 500;
        }
        .btn-back:hover {
            background-color: #f8f9fa;
        }
        .sticky-top { top: 20px; }
        .text-blue { color: var(--primary-blue); }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header-section">
            <div class="container">
                <div class="d-flex justify-content-between align-items-center">
                    <h2 class="text-blue fw-bold m-0"><i class="bi bi-megaphone-fill"></i> Academy Support</h2>
                    <asp:HyperLink ID="lnkBack" runat="server" NavigateUrl="AcademyDashboard.aspx" CssClass="btn btn-back">
                        <i class="bi bi-arrow-left"></i> Back to Home
                    </asp:HyperLink>
                </div>
            </div>
        </div>

        <div class="container pb-5">
            <div class="row g-4">
                <div class="col-lg-4">
                    <div class="card msg-card p-4 sticky-top">
                        <h4 class="mb-3 text-blue fw-bold"><i class="bi bi-pencil-square"></i> New Message</h4>
                        <div class="mb-3">
                            <label class="form-label fw-semibold text-muted">Subject</label>
                            <asp:TextBox ID="txtSub" runat="server" CssClass="form-control" placeholder="Muxuu ku saabsan yahay?"></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold text-muted">Message Body</label>
                            <asp:TextBox ID="txtMsg" runat="server" TextMode="MultiLine" Rows="5" CssClass="form-control" placeholder="Halkan ku qor fariintaada..."></asp:TextBox>
                        </div>
                        <asp:Button ID="btnSend" runat="server" Text="Send Message" CssClass="btn btn-primary-custom w-100 fw-bold" OnClick="btnSend_Click" />
                    </div>
                </div>

                <div class="col-lg-8">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h4 class="fw-bold"><i class="bi bi-chat-dots"></i> Recent Conversations</h4>
                        <span class="badge rounded-pill bg-primary px-3">Official</span>
                    </div>

                    <asp:Repeater ID="rptMessages" runat="server">
                        <ItemTemplate>
                            <div class='card msg-card p-4 mb-3 <%# Eval("SenderType").ToString() == "Admin" ? "msg-admin" : "msg-me" %>'>
                                <div class="d-flex justify-content-between align-items-center border-bottom pb-2 mb-3">
                                    <h6 class="mb-0 fw-bold text-uppercase" style="font-size: 0.85rem;">
                                        <%# Eval("SenderType").ToString() == "Admin" ? "<span class='text-primary'><i class='bi bi-patch-check-fill'></i> Admin Support</span>" : "<span class='text-muted'><i class='bi bi-person-fill'></i> Sent by Me</span>" %>
                                    </h6>
                                    <small class="text-muted"><i class="bi bi-clock"></i> <%# Eval("SentDate", "{0:dd MMM yyyy HH:mm}") %></small>
                                </div>
                                <h5 class="fw-bold"><%# Eval("Subject") %></h5>
                                <p class="mb-0 text-secondary" style="line-height: 1.6;"><%# Eval("MessageBody") %></p>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>
    </form>
</body>
</html>