<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RequestAcademy.aspx.cs" Inherits="FootballAcademy.RequestAcademy" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Academy Registration | Elite System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    
    <style>
        body {
            background: linear-gradient(135deg, #0A2540 0%, #1E40AF 100%);
            background-attachment: fixed;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 10px;
            overflow: hidden; /* Waxay ka hortagaysaa body scroll haddii screen-ku yaryahay */
        }

        .registration-card {
            background: #ffffff;
            border-radius: 20px;
            padding: 25px 35px; /* Padding-ka waa la yareeyay */
            width: 100%;
            max-width: 500px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.3);
            color: #333;
        }

        .header-title {
            font-weight: 700;
            color: #0A2540;
            margin-bottom: 2px;
            font-size: 1.5rem; /* Cabirka madaxa waa la yareeyay */
        }

        .sub-text {
            color: #666;
            font-size: 0.85rem;
            margin-bottom: 20px;
        }

        .form-label {
            font-weight: 600;
            color: #0A2540;
            font-size: 0.75rem; /* Labels aad u yar si booska loo badbaadiyo */
            margin-bottom: 4px;
            display: block;
            text-transform: uppercase;
        }

        .custom-input {
            background: #f8f9fa !important;
            border: 1.5px solid #eee !important;
            border-radius: 8px !important;
            padding: 8px 12px !important; /* Input height waa la dhimay */
            font-size: 0.9rem !important;
            color: #333 !important;
        }

        .custom-input:focus {
            border-color: #1E40AF !important;
            box-shadow: 0 0 0 3px rgba(30, 64, 175, 0.1) !important;
        }

        .upload-area {
            border: 2px dashed #cbd5e1;
            border-radius: 10px;
            padding: 10px; /* Aad u yar */
            text-align: center;
            background: #fcfcfc;
            cursor: pointer;
        }

        .upload-icon {
            font-size: 1.2rem;
            color: #1E40AF;
        }

        .btn-submit {
            background: linear-gradient(135deg, #0A2540 0%, #1E40AF 100%);
            color: #fff !important;
            border: none;
            border-radius: 8px;
            padding: 12px;
            font-weight: 700;
            font-size: 0.9rem;
            width: 100%;
            margin-top: 10px;
            text-transform: uppercase;
        }

        .back-home {
            position: absolute;
            top: 15px;
            left: 15px;
            color: #fff;
            text-decoration: none;
            font-size: 0.85rem;
            background: rgba(255,255,255,0.15);
            padding: 5px 12px;
            border-radius: 50px;
        }

        /* Si wax walba hal screen ugu soo haraan */
        .mb-2-custom { margin-bottom: 12px !important; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <a href="Default.aspx" class="back-home"><i class="bi bi-house-door me-1"></i> Home</a>

        <div class="registration-card">
            <div class="text-center">
                <h2 class="header-title">Academy Request</h2>
                <p class="sub-text">Buuxi xogta si aad account u hesho.</p>
            </div>

            <div class="row">
                <div class="col-12 mb-2-custom">
                    <label class="form-label">Academy Name</label>
                    <asp:TextBox ID="txtAcademyName" runat="server" CssClass="form-control custom-input" placeholder="E.g. Banadir Academy"></asp:TextBox>
                </div>

                <div class="col-md-7 mb-2-custom">
                    <label class="form-label">Email Address</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control custom-input" placeholder="mail@academy.com" TextMode="Email"></asp:TextBox>
                </div>
                <div class="col-md-5 mb-2-custom">
                    <label class="form-label">Contact No</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control custom-input" placeholder="061..."></asp:TextBox>
                </div>

                <div class="col-12 mb-2-custom">
                    <label class="form-label">Dashboard Logo</label>
                    <div class="upload-area d-flex align-items-center justify-content-center">
                        <i class="bi bi-image upload-icon me-2"></i>
                        <asp:FileUpload ID="fuLogo" runat="server" CssClass="form-control form-control-sm border-0 bg-transparent shadow-none" style="font-size: 0.8rem;"/>
                    </div>
                </div>

                <div class="col-12">
                    <asp:Button ID="btnSubmit" runat="server" Text="Submit Application" CssClass="btn btn-submit" OnClick="btnSubmit_Click" />
                </div>
            </div>

            <div class="text-center mt-3">
                <small style="font-size: 0.7rem; color: #aaa;">Elite Academy System &copy; 2026</small>
            </div>
        </div>
    </form>
</body>
</html>