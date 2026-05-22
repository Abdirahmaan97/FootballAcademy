<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Staff.aspx.cs" Inherits="FootballAcademy.Staff" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Add Staff | Focus Mode</title>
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
            padding: 15px; 
        }
        
        .reg-card { 
            max-width: 600px; 
            width: 100%; 
            margin: auto; 
            background: white; 
            padding: 30px; 
            border-radius: 20px; 
            box-shadow: 0 10px 40px rgba(0,0,0,0.08); 
            border-top: 6px solid var(--primary-blue); 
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
            color: white;
            transition: 0.3s;
        }

        .btn-primary-custom:hover {
            background-color: #004494;
            transform: translateY(-1px);
            color: white;
        }

        .btn-dashboard {
            border-radius: 8px;
            font-weight: 500;
            color: var(--primary-blue);
            border: 1px solid #dee2e6;
            text-decoration: none;
        }

        .btn-dashboard:hover {
            background-color: #f8f9fa;
        }

        @media (min-width: 768px) {
            .reg-card { padding: 40px; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" class="w-100">
        <div class="container d-flex justify-content-center">
            <div class="reg-card">
                <div class="d-flex flex-column flex-sm-row justify-content-between align-items-center mb-4 gap-2">
                    <h3 class="fw-bold m-0 text-dark text-center text-sm-start">
                        <i class="bi bi-people-fill text-primary"></i> New Staff Member
                    </h3>
                    <a href="AcademyDashboard.aspx" class="btn btn-dashboard btn-sm w-100 w-sm-auto text-center">
                        <i class="bi bi-house"></i> Dashboard
                    </a>
                </div>

                <div class="row g-3">
                    <div class="col-12">
                        <label class="form-label">Full Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Geli magaca oo dhamaystiran"></asp:TextBox>
                    </div>

                    <div class="col-12 col-md-6">
                        <label class="form-label">Job Title</label>
                        <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="E.g. Manager"></asp:TextBox>
                    </div>
                    <div class="col-12 col-md-6">
                        <label class="form-label">Phone Number</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="061XXXXXXX"></asp:TextBox>
                    </div>

                    <div class="col-12">
                        <label class="form-label">Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="staff@email.com" TextMode="Email"></asp:TextBox>
                    </div>

                    <div class="col-12 mt-4">
                        <asp:Button ID="btnSave" runat="server" Text="Save Staff Member" CssClass="btn btn-primary-custom w-100 shadow-sm" OnClick="btnSave_Click" />
                    </div>
                </div>
            </div>
        </div>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>