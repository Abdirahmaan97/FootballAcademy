<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Players.aspx.cs" Inherits="FootballAcademy.Players" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Add Player & Contract | Focus Mode</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style>
        :root {
            --primary-blue: #0056b3;
            --accent-blue: #007bff;
        }
        body { 
            background: #f4f7f6; 
            display: flex; 
            align-items: center; 
            min-height: 100vh; 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            justify-content:center; 
            padding: 20px;
        }
        .reg-card { 
            max-width: 650px; 
            width: 100%; 
            background: white; 
            padding: 30px; 
            border-radius: 20px; 
            box-shadow: 0 10px 40px rgba(0,0,0,0.08); 
            border-top: 6px solid var(--primary-blue); 
        }
        .section-title { 
            font-size: 0.8rem; 
            text-transform: uppercase; 
            letter-spacing: 1.5px; 
            color: var(--primary-blue); 
            font-weight: 800; 
            background: #f0f7ff;
            padding: 8px 15px;
            border-radius: 5px;
            display: inline-block;
            margin-bottom: 20px; 
        }
        .form-label {
            font-weight: 600;
            color: #444;
            font-size: 0.9rem;
            margin-bottom: 5px;
        }
        .form-control {
            border-radius: 10px;
            padding: 12px;
            border: 1px solid #dee2e6;
            transition: 0.3s;
        }
        .form-control:focus {
            border-color: var(--accent-blue);
            box-shadow: 0 0 0 0.25rem rgba(0, 123, 255, 0.15);
        }
        .btn-primary-custom {
            background-color: var(--primary-blue);
            border: none;
            padding: 14px;
            border-radius: 10px;
            font-weight: bold;
            letter-spacing: 0.5px;
            transition: 0.3s;
        }
        .btn-primary-custom:hover {
            background-color: #004494;
            transform: translateY(-1px);
        }
        .btn-dashboard {
            border-radius: 8px;
            font-weight: 500;
            color: var(--primary-blue);
            border: 1px solid #dee2e6;
        }
        .btn-dashboard:hover {
            background-color: #f8f9fa;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" class="w-100 d-flex justify-content-center">
        <div class="reg-card">
            <div class="d-flex flex-column flex-sm-row justify-content-between align-items-center mb-4 gap-3">
                <h3 class="fw-bold m-0 text-dark">
                    <i class="bi bi-person-plus-fill text-primary"></i> Player Registration
                </h3>
                <a href="AcademyDashboard.aspx" class="btn btn-dashboard btn-sm">
                    <i class="bi bi-house"></i> Dashboard
                </a>
            </div>

            <div class="row g-3">
                <div class="col-12"><div class="section-title">Personal Information</div></div>
                
                <div class="col-12">
                    <label class="form-label">Full Name</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="E.g. Mohamed Ali"></asp:TextBox>
                </div>

                <div class="col-12 col-md-6">
                    <label class="form-label">Position</label>
                    <asp:TextBox ID="txtPos" runat="server" CssClass="form-control" placeholder="E.g. Striker"></asp:TextBox>
                </div>

                <div class="col-12 col-md-6">
                    <label class="form-label">Phone Number</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="061XXXXXXX"></asp:TextBox>
                </div>

                <div class="col-12 col-md-8">
                    <label class="form-label">Email Address</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="player@email.com" TextMode="Email"></asp:TextBox>
                </div>
                
                <div class="col-12 col-md-4">
                    <label class="form-label text-danger">Shirt Number (#)</label>
                    <asp:TextBox ID="txtShirtNumber" runat="server" CssClass="form-control" placeholder="10" TextMode="Number"></asp:TextBox>
                </div>

                <div class="col-12 mt-4"><div class="section-title">Contract Details</div></div>
                
                <div class="col-12 col-md-6">
                    <label class="form-label">Agreement Start</label>
                    <asp:TextBox ID="txtStartDate" runat="server" CssClass="form-control bg-light" ReadOnly="true"></asp:TextBox>
                </div>

                <div class="col-12 col-md-6">
                    <label class="form-label">Agreement End Date</label>
                    <asp:TextBox ID="txtEndDate" runat="server" CssClass="form-control" TextMode="Date" style="border-left: 3px solid #007bff;"></asp:TextBox>
                </div>

                <div class="col-12 mt-4">
                    <asp:Button ID="btnSave" runat="server" Text="Register Player & Contract" CssClass="btn btn-primary-custom w-100 shadow-sm" OnClick="btnSave_Click" />
                </div>
            </div>
        </div>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>