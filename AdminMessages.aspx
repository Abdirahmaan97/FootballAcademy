<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminMessages.aspx.cs" Inherits="FootballAcademy.AdminMessages" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin Communication</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        /* Light Design - Blue & White Theme */
        body { 
            background-color: #f4f7fe; 
            color: #333; 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
        }
        
        .card { 
            background: #ffffff; 
            border: none; 
            border-radius: 15px; 
            box-shadow: 0 4px 20px rgba(0,0,0,0.05);
        }

        .header-box {
            background: linear-gradient(135deg, #007bff 0%, #0056b3 100%);
            padding: 30px;
            border-radius: 0 0 30px 30px;
            color: white;
            margin-bottom: 30px;
            box-shadow: 0 4px 15px rgba(0,123,255,0.2);
        }

        .form-select, .form-control { 
            background: #ffffff !important; 
            color: #333 !important; 
            border: 1px solid #dee2e6 !important; 
            border-radius: 8px;
        }

        /* Message Styling */
        .msg-card {
            transition: 0.3s;
            border-left: 4px solid transparent;
        }

        .msg-unread { 
            border-left-color: #007bff !important; 
            background: #f0f7ff !important; 
        }

        .msg-read { 
            border-left-color: #dee2e6 !important; 
            background: #ffffff !important;
            opacity: 0.8;
        }

        .msg-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
        }

        .clickable-name { 
            cursor: pointer; 
            font-weight: 600;
            color: #007bff;
        }

        .btn-send {
            background: #007bff;
            border: none;
            padding: 12px;
            font-weight: 600;
        }
        
        .btn-send:hover {
            background: #0056b3;
        }

        .btn-back { 
            background: rgba(255,255,255,0.2); 
            color: white; 
            border: 1px solid rgba(255,255,255,0.4); 
            border-radius: 50px;
        }
        
        .btn-back:hover { 
            background: white; 
            color: #007bff; 
        }

        label {
            font-weight: 600;
            color: #555;
            margin-bottom: 5px;
        }
    </style>
    <script>
        function showMessage(sender, subject, body, msgId) {
            Swal.fire({
                title: `<span style="color:#007bff">${sender}</span>`,
                html: `<div style="text-align:left; color:#333"><b style="color:#0056b3">Subject:</b> ${subject}<br><br><b style="color:#0056b3">Message:</b><br>${body}</div>`,
                background: '#fff',
                confirmButtonColor: '#007bff',
                confirmButtonText: 'Xir'
            }).then((result) => {
                __doPostBack('MarkAsRead', msgId);
            });
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header-box">
            <div class="container d-flex justify-content-between align-items-center">
                <div>
                    <h2 class="m-0 fw-bold"><i class="bi bi-megaphone-fill me-2"></i> Academy Broadcast</h2>
                    <p class="m-0 opacity-75 small">Manage communications across all academies</p>
                </div>
                <asp:HyperLink ID="lnkBack" runat="server" NavigateUrl="SuperAdmin.aspx" CssClass="btn btn-back px-4">
                    <i class="bi bi-arrow-left"></i> Back to Dashboard
                </asp:HyperLink>
            </div>
        </div>

        <div class="container">
            <div class="row">
                <div class="col-md-5 mb-4">
                    <div class="card p-4">
                        <h5 class="fw-bold text-primary mb-3"><i class="bi bi-send-plus me-2"></i>Send New Message</h5>
                        <div class="mb-3">
                            <label>Target Academy:</label>
                            <asp:DropDownList ID="ddlAcademies" runat="server" CssClass="form-select"></asp:DropDownList>
                        </div>
                        <div class="mb-3">
                            <label>Subject:</label>
                            <asp:TextBox ID="txtSub" runat="server" CssClass="form-control" placeholder="Enter subject..."></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <label>Message Content:</label>
                            <asp:TextBox ID="txtMsg" runat="server" TextMode="MultiLine" Rows="5" CssClass="form-control" placeholder="Write your message here..."></asp:TextBox>
                        </div>
                        <asp:Button ID="btnSend" runat="server" Text="Push Communication" CssClass="btn btn-primary w-100 btn-send shadow" OnClick="btnSend_Click" />
                    </div>
                </div>

                <div class="col-md-7">
                    <div class="card p-4">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h5 class="fw-bold text-primary m-0"><i class="bi bi-inbox me-2"></i>Academy Inbox</h5>
                            <div class="d-flex align-items-center gap-2">
                                <asp:LinkButton ID="btnMarkAll" runat="server" CssClass="btn btn-sm btn-outline-primary rounded-pill px-3" OnClick="btnMarkAll_Click">
                                    <i class="bi bi-check2-all"></i> Mark All
                                </asp:LinkButton>
                                
                                <asp:Literal ID="litCountBox" runat="server"></asp:Literal>
                                
                                <asp:Label ID="lblBadgeTirada" runat="server" CssClass="badge bg-danger rounded-pill"></asp:Label>
                            </div>
                        </div>
                        <hr class="mt-0 mb-4 opacity-10">
                        
                        <div class="message-list">
                            <asp:Repeater ID="rptAdminInbox" runat="server">
                                <ItemTemplate>
                                    <div class='card p-3 mb-3 msg-card shadow-sm <%# Eval("IsRead").ToString() == "False" || Eval("IsRead").ToString() == "0" ? "msg-unread" : "msg-read" %>'>
                                        <div class="d-flex justify-content-between align-items-center mb-2">
                                            <span class="badge bg-white text-primary border border-primary-subtle clickable-name p-2 px-3 shadow-sm" 
                                                  onclick="showMessage('<%# Eval("SenderName") %>', '<%# Eval("Subject") %>', '<%# Eval("MessageBody").ToString().Replace("'","\\'") %>', '<%# Eval("MessageID") %>')">
                                                <i class="bi bi-person-fill me-1"></i> <%# Eval("SenderName") %>
                                            </span>
                                            <div class="d-flex align-items-center">
                                                <%# Eval("IsRead").ToString() == "False" || Eval("IsRead").ToString() == "0" ? "<span class='badge bg-primary me-2 small'>New</span>" : "" %>
                                                <small class="text-muted fw-semibold"><i class="bi bi-clock me-1"></i> <%# Eval("SentDate", "{0:dd MMM HH:mm}") %></small>
                                            </div>
                                        </div>
                                        <h6 class="mb-1 fw-bold text-dark"><%# Eval("Subject") %></h6>
                                        <p class="text-muted mb-0 small text-truncate" style="max-width: 90%;">
                                            <%# Eval("MessageBody") %>
                                        </p>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>