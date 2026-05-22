<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminSecurity.aspx.cs" Inherits="FootballAcademy.AdminSecurity" %>
<!DOCTYPE html>
<html lang="so">
<head runat="server">
    <title>Admin | Password Security</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap');
        :root { --navy: #0A2540; --royal-blue: #1E40AF; --pure-white: #FFFFFF; --gray-50: #F9FAFB; --gray-200: #E5E7EB; }
        body { font-family: 'Inter', sans-serif; background: linear-gradient(135deg, #0A2540 0%, #1E40AF 100%); height: 100vh; display: flex; align-items: center; justify-content: center; margin: 0; padding: 20px; }
        .recovery-card { background: var(--pure-white); border-radius: 20px; padding: 40px 35px; box-shadow: 0 35px 60px rgba(0,0,0,0.2); width: 100%; max-width: 420px; text-align: center; }
        .steps-wrapper { display: flex; justify-content: center; gap: 15px; margin-bottom: 30px; }
        .step-dot { width: 35px; height: 35px; border-radius: 10px; background: #F3F4F6; display: flex; align-items: center; justify-content: center; font-weight: 700; transition: 0.3s; }
        .step-dot.active { background: var(--royal-blue); color: white; transform: scale(1.1); }
        .icon-box { width: 70px; height: 70px; background: var(--gray-50); border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 20px; color: var(--royal-blue); border: 1px solid var(--gray-200); }
        .text-input { width: 100%; padding: 15px; background: var(--gray-50); border: 2px solid var(--gray-200); border-radius: 12px; margin-bottom: 20px; outline: none; }
        .action-button { width: 100%; padding: 16px; background: var(--royal-blue); color: white; border: none; border-radius: 12px; font-weight: 700; cursor: pointer; box-shadow: 0 8px 20px rgba(30, 64, 175, 0.2); }
        .action-button:hover { background: var(--navy); transform: translateY(-2px); }
        .back-to-login { display: block; margin-top: 25px; color: var(--royal-blue); text-decoration: none; font-weight: 600; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="sm1" runat="server"></asp:ScriptManager>
        <div class="recovery-card">
            <div class="icon-box"><i class="bi bi-shield-lock-fill fs-2"></i></div>
            <h2>Admin Security</h2>
            <p>Beddel ama soo cesho Password-ka Admin-ka.</p>

            <asp:MultiView ID="mvAdminSecurity" runat="server" ActiveViewIndex="0">
                <%-- Step 1: Email Verification --%>
                <asp:View ID="viewEmail" runat="server">
                    <div class="steps-wrapper">
                        <div class="step-dot active">1</div><div class="step-dot">2</div><div class="step-dot">3</div>
                    </div>
                    <asp:TextBox ID="txtAdminEmail" runat="server" CssClass="text-input" placeholder="Geli Admin Email-kaaga"></asp:TextBox>
                    <asp:Button ID="btnCheckEmail" runat="server" Text="Verify Admin Email" CssClass="action-button" OnClick="btnCheckEmail_Click" />
                </asp:View>

                <%-- Step 2: OTP Verification --%>
                <asp:View ID="viewOTP" runat="server">
                    <div class="steps-wrapper">
                        <div class="step-dot">1</div><div class="step-dot active">2</div><div class="step-dot">3</div>
                    </div>
                    <asp:TextBox ID="txtOTP" runat="server" CssClass="text-input text-center fs-4 fw-bold" placeholder="000000" MaxLength="6"></asp:TextBox>
                    <asp:Button ID="btnVerifyOTP" runat="server" Text="Confirm Code" CssClass="action-button" OnClick="btnVerifyOTP_Click" />
                </asp:View>

                <%-- Step 3: Password Reset --%>
                <asp:View ID="viewReset" runat="server">
                    <div class="steps-wrapper">
                        <div class="step-dot">1</div><div class="step-dot">2</div><div class="step-dot active">3</div>
                    </div>
                    <asp:TextBox ID="txtNewPass" runat="server" CssClass="text-input" TextMode="Password" placeholder="New Password"></asp:TextBox>
                    <asp:TextBox ID="txtConfirmPass" runat="server" CssClass="text-input" TextMode="Password" placeholder="Confirm Password"></asp:TextBox>
                    <asp:Button ID="btnUpdatePass" runat="server" Text="Update Admin Password" CssClass="action-button" OnClick="btnUpdatePass_Click" />
                </asp:View>
            </asp:MultiView>

            <a href="SuperAdmin.aspx" class="back-to-login"><i class="bi bi-arrow-left"></i> Back to Dashboard</a>
        </div>
    </form>
</body>
</html>