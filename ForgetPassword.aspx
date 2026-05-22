<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ForgetPassword.aspx.cs" Inherits="FootballAcademy.ForgetPassword" %>
<!DOCTYPE html>
<html lang="so">
<head runat="server">
    <title>Football Management | Password Recovery</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap');
        
        :root {
            --navy: #0A2540;
            --royal-blue: #1E40AF;
            --sky-blue: #38BDF8;
            --emerald: #10B981;
            --pure-white: #FFFFFF;
            --gray-50: #F9FAFB;
            --gray-100: #F3F4F6;
            --gray-200: #E5E7EB;
            --gray-800: #1F2937;
            --shadow-xl: 0 35px 60px rgba(0, 0, 0, 0.2);
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #0A2540 0%, #1E40AF 100%);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0;
            padding: 20px;
            overflow: hidden;
        }

        .recovery-container {
            width: 100%;
            max-width: 420px;
            animation: fadeInDown 0.6s ease-out;
        }

        .recovery-card {
            background: var(--pure-white);
            border-radius: 20px;
            padding: 40px 35px;
            box-shadow: var(--shadow-xl);
            border: 1px solid var(--gray-200);
            text-align: center;
        }

        .steps-wrapper {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 30px;
        }

        .step-dot {
            width: 35px;
            height: 35px;
            border-radius: 10px;
            background: var(--gray-100);
            color: var(--gray-800);
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        .step-dot.active {
            background: var(--royal-blue);
            color: white;
            box-shadow: 0 5px 15px rgba(30, 64, 175, 0.3);
            transform: scale(1.1);
        }

        .icon-box {
            width: 70px;
            height: 70px;
            background: var(--gray-50);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            color: var(--royal-blue);
            border: 1px solid var(--gray-200);
        }

        h2 { font-weight: 800; color: var(--navy); font-size: 24px; margin-bottom: 8px; }
        p { color: #6B7280; font-size: 14px; margin-bottom: 25px; }

        .form-field { text-align: left; margin-bottom: 20px; }
        .field-label { display: block; margin-bottom: 8px; color: var(--navy); font-weight: 600; font-size: 13px; text-transform: uppercase; }
        
        .text-input {
            width: 100%;
            padding: 15px 20px;
            background: var(--gray-50);
            border: 2px solid var(--gray-200);
            border-radius: 12px;
            font-size: 15px;
            outline: none;
            transition: 0.3s;
        }

        .text-input:focus {
            border-color: var(--sky-blue);
            background: white;
            box-shadow: 0 0 0 3px rgba(56, 189, 248, 0.1);
        }

        .action-button {
            width: 100%;
            padding: 16px;
            background: var(--royal-blue);
            color: white;
            border: none;
            border-radius: 12px;
            font-weight: 700;
            font-size: 15px;
            cursor: pointer;
            transition: 0.3s;
            box-shadow: 0 8px 20px rgba(30, 64, 175, 0.2);
        }

        .action-button:hover {
            background: var(--navy);
            transform: translateY(-2px);
        }

        .back-to-login {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin-top: 25px;
            color: var(--royal-blue);
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
            transition: 0.3s;
        }

        .back-to-login:hover { color: var(--navy); }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <div class="recovery-container animate__animated animate__fadeIn">
            <div class="recovery-card">
                
                <div class="icon-box">
                    <i class="bi bi-shield-lock-fill fs-2"></i>
                </div>

                <h2>Password Recovery</h2>
                <p>Raac talaabooyinka si aad u soo ceshato password-kaaga.</p>

                <asp:MultiView ID="mvForgetPass" runat="server" ActiveViewIndex="0">
                    
                    <asp:View ID="viewEmail" runat="server">
                        <div class="steps-wrapper">
                            <div class="step-dot active">1</div>
                            <div class="step-dot">2</div>
                            <div class="step-dot">3</div>
                        </div>
                        <div class="form-field">
                            <label class="field-label">Email-ka Academy-ga</label>
                            <asp:TextBox ID="txtRecoveryEmail" runat="server" CssClass="text-input" placeholder="Geli email-kaaga"></asp:TextBox>
                        </div>
                        <asp:Button ID="btnCheckEmail" runat="server" Text="Verify Email" CssClass="action-button" OnClick="btnCheckEmail_Click" />
                    </asp:View>

                    <asp:View ID="viewOTP" runat="server">
                        <div class="steps-wrapper">
                            <div class="step-dot">1</div>
                            <div class="step-dot active">2</div>
                            <div class="step-dot">3</div>
                        </div>
                        <div class="form-field">
                            <label class="field-label">Verification Code</label>
                            <asp:TextBox ID="txtOTP" runat="server" CssClass="text-input text-center fs-4 fw-bold" placeholder="000000" MaxLength="6" style="letter-spacing: 5px;"></asp:TextBox>
                        </div>
                        <asp:Button ID="btnVerifyOTP" runat="server" Text="Confirm Code" CssClass="action-button" OnClick="btnVerifyOTP_Click" />
                    </asp:View>

                    <asp:View ID="viewReset" runat="server">
                        <div class="steps-wrapper">
                            <div class="step-dot">1</div>
                            <div class="step-dot">2</div>
                            <div class="step-dot active">3</div>
                        </div>
                        <div class="form-field">
                            <label class="field-label">New Password</label>
                            <asp:TextBox ID="txtNewPass" runat="server" CssClass="text-input" TextMode="Password" placeholder="••••••••"></asp:TextBox>
                        </div>
                        <div class="form-field">
                            <label class="field-label">Confirm Password</label>
                            <asp:TextBox ID="txtConfirmPass" runat="server" CssClass="text-input" TextMode="Password" placeholder="••••••••"></asp:TextBox>
                        </div>
                        <asp:Button ID="btnUpdatePass" runat="server" Text="Update Password" CssClass="action-button" OnClick="btnUpdatePass_Click" />
                    </asp:View>

                </asp:MultiView>

                <a href="Login.aspx" class="back-to-login">
                    <i class="bi bi-arrow-left"></i> Ku laabo Login-ka
                </a>

            </div>
        </div>
    </form>
</body>
</html>