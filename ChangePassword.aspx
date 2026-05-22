<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ChangePassword.aspx.cs" Inherits="FootballAcademy.ChangePassword" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Security - Change Password</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        body { background-color: #0f172a; color: white; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .auth-card { background: #1e293b; border: 1px solid #334155; border-radius: 16px; max-width: 450px; margin: 80px auto; padding: 30px; box-shadow: 0 10px 25px rgba(0,0,0,0.3); }
        .step-indicator { display: flex; justify-content: space-between; margin-bottom: 30px; }
        .step { width: 35px; height: 35px; border-radius: 50%; background: #334155; display: flex; align-items: center; justify-content: center; font-weight: bold; color: #94a3b8; }
        .step.active { background: #00f2ff; color: #0f172a; box-shadow: 0 0 15px rgba(0, 242, 255, 0.4); }
        .form-control { background: #0f172a !important; border: 1px solid #334155 !important; color: white !important; padding: 12px; }
        .form-control:focus { border-color: #00f2ff !important; box-shadow: none; }
        .btn-primary { background: #00f2ff; border: none; color: #0f172a; font-weight: 600; padding: 12px; transition: 0.3s; }
        .btn-primary:hover { background: #00d8e4; transform: translateY(-2px); }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container text-center">
            <div class="auth-card">
                <h4 class="mb-2">Security Settings</h4>
                <p class="text-secondary small mb-4">Fadlan raac talaabooyinka si aad u bedesho password-ka.</p>

                <asp:MultiView ID="mvChangePass" runat="server" ActiveViewIndex="0">
                    <asp:View ID="viewEmail" runat="server">
                        <div class="step-indicator">
                            <div class="step active">1</div>
                            <div class="step">2</div>
                            <div class="step">3</div>
                        </div>
                        <div class="text-start mb-3">
                            <label class="small text-info">Geli Email-ka Academy-ga:</label>
                            <asp:TextBox ID="txtVerifyEmail" runat="server" CssClass="form-control mt-1" placeholder="example@email.com"></asp:TextBox>
                        </div>
                        <asp:Button ID="btnVerifyEmail" runat="server" Text="Send Verification Code" CssClass="btn btn-primary w-100" OnClick="btnVerifyEmail_Click" />
                    </asp:View>

                    <asp:View ID="viewOTP" runat="server">
                        <div class="step-indicator">
                            <div class="step">1</div>
                            <div class="step active">2</div>
                            <div class="step">3</div>
                        </div>
                        <p class="small text-warning">Code 6-digit ah ayaa loo diray email-kaaga.</p>
                        <div class="text-start mb-3 text-center">
                            <asp:TextBox ID="txtOTP" runat="server" CssClass="form-control text-center fs-4" placeholder="0 0 0 0 0 0" MaxLength="6" style="letter-spacing: 10px;"></asp:TextBox>
                        </div>
                        <asp:Button ID="btnVerifyOTP" runat="server" Text="Verify Code" CssClass="btn btn-primary w-100" OnClick="btnVerifyOTP_Click" />
                    </asp:View>

                    <asp:View ID="viewNewPass" runat="server">
                        <div class="step-indicator">
                            <div class="step">1</div>
                            <div class="step">2</div>
                            <div class="step active">3</div>
                        </div>
                        <div class="text-start mb-3">
                            <label class="small">New Password:</label>
                            <asp:TextBox ID="txtNewPass" runat="server" CssClass="form-control mt-1" TextMode="Password"></asp:TextBox>
                        </div>
                        <div class="text-start mb-4">
                            <label class="small">Confirm Password:</label>
                            <asp:TextBox ID="txtConfirmPass" runat="server" CssClass="form-control mt-1" TextMode="Password"></asp:TextBox>
                        </div>
                        <asp:Button ID="btnFinalChange" runat="server" Text="Update Password" CssClass="btn btn-primary w-100" OnClick="btnFinalChange_Click" />
                    </asp:View>
                </asp:MultiView>
                
                <div class="mt-4 pt-3 border-top border-secondary">
                    <a href="AcademyDashboard.aspx" class="text-secondary text-decoration-none small"><i class="bi bi-arrow-left"></i> Ku noqo Dashboard</a>
                </div>
            </div>
        </div>
    </form>
</body>
</html>