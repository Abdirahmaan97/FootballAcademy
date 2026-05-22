<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="InjuryRegistration.aspx.cs" Inherits="FootballAcademy.InjuryRegistration" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Injury Management | Academy</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        /* Light & Blue System Design */
        body { 
            background-color: #f4f7fe; 
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; 
            color: #333;
        }

        .header-section {
            background: linear-gradient(135deg, #007bff 0%, #0056b3 100%);
            padding: 40px 0;
            color: white;
            border-radius: 0 0 30px 30px;
            margin-bottom: 40px;
            box-shadow: 0 4px 15px rgba(0, 123, 255, 0.2);
        }

        .card { 
            border: none; 
            border-radius: 20px; 
            background: #ffffff;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            transition: 0.3s ease; 
        }
        
        .card:hover { 
            transform: translateY(-5px); 
            box-shadow: 0 12px 25px rgba(0,0,0,0.1); 
        }

        .section-title { 
            border-left: 5px solid #007bff; 
            padding-left: 12px; 
            margin-bottom: 25px; 
            font-weight: 700;
            color: #0056b3;
        }

        .section-title.text-success { border-left-color: #198754; color: #198754; }

        .btn-custom { 
            border-radius: 12px; 
            padding: 12px 20px; 
            font-weight: 600; 
            transition: 0.3s;
        }

        .form-label { color: #555; font-size: 0.9rem; }

        .form-control {
            border-radius: 10px;
            padding: 12px;
            border: 1px solid #dee2e6;
            background-color: #f8f9fa;
        }

        .form-control:focus {
            background-color: #fff;
            border-color: #007bff;
            box-shadow: 0 0 0 0.25rem rgba(0, 123, 255, 0.1);
        }

        .input-group .btn {
            border-top-right-radius: 10px;
            border-bottom-right-radius: 10px;
        }

        .alert {
            border: none;
            border-radius: 12px;
        }

        @media (max-width: 576px) {
            .header-section { padding: 30px 0; }
            h2 { font-size: 1.6rem; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header-section text-center">
            <div class="container">
                <h2 class="fw-bold m-0">
                    <i class="bi bi-heart-pulse-fill me-2"></i> Injury Management
                </h2>
                <p class="opacity-75 mt-2 mb-0">Track player health and recovery status</p>
            </div>
        </div>

        <div class="container">
            <div class="row g-4 justify-content-center">
                <div class="col-12 col-lg-5">
                    <div class="card p-3 p-md-4 h-100">
                        <h5 class="section-title">
                            <i class="bi bi-plus-circle-dotted me-2"></i>Register New Injury
                        </h5>
                        
                        <div class="mb-4">
                            <label class="form-label fw-bold">Player Phone Number</label>
                            <div class="input-group">
                                <asp:TextBox ID="txtPhoneSearch" runat="server" CssClass="form-control" placeholder="E.g. 061XXXXXXX"></asp:TextBox>
                                <asp:Button ID="btnSearchInjury" runat="server" Text="Search" CssClass="btn btn-primary px-4" OnClick="btnSearchInjury_Click" />
                            </div>
                        </div>

                        <asp:Panel ID="pnlInjuryDetails" runat="server" Visible="false">
                            <div class="alert alert-primary bg-light border-start border-primary border-4 shadow-sm mb-4">
                                <div class="d-flex align-items-center">
                                    <i class="bi bi-person-check-fill fs-4 me-3 text-primary"></i>
                                    <div>
                                        <small class="text-muted d-block">Player Name</small>
                                        <strong class="text-dark"><asp:Literal ID="litPlayerName" runat="server"></asp:Literal></strong>
                                        <asp:HiddenField ID="hfPlayerID" runat="server" />
                                    </div>
                                </div>
                            </div>

                            <div class="mb-4">
                                <label class="form-label fw-bold text-danger">Injury Description</label>
                                <asp:TextBox ID="txtInjuryDesc" runat="server" CssClass="form-control" placeholder="Specify injury details (e.g. Ankle Sprain)..." TextMode="MultiLine" Rows="2"></asp:TextBox>
                            </div>
                            
                            <asp:Button ID="btnSaveInjury" runat="server" Text="Confirm & Register" CssClass="btn btn-danger btn-custom w-100 shadow-sm" OnClick="btnSaveInjury_Click" />
                        </asp:Panel>
                    </div>
                </div>

                <div class="col-12 col-lg-5">
                    <div class="card p-3 p-md-4 h-100">
                        <h5 class="section-title text-success">
                            <i class="bi bi-check-circle-fill me-2"></i>Recovery Status
                        </h5>

                        <div class="mb-4">
                            <label class="form-label fw-bold">Player Phone Number</label>
                            <div class="input-group">
                                <asp:TextBox ID="txtPhoneRecover" runat="server" CssClass="form-control" placeholder="Search injured player..."></asp:TextBox>
                                <asp:Button ID="btnSearchRecover" runat="server" Text="Search" CssClass="btn btn-success px-4" OnClick="btnSearchRecover_Click" />
                            </div>
                        </div>

                        <asp:Panel ID="pnlRecoverDetails" runat="server" Visible="false">
                            <div class="alert alert-warning bg-light border-start border-warning border-4 shadow-sm mb-4">
                                <div class="mb-2">
                                    <i class="bi bi- person-heart text-warning me-2"></i>
                                    <strong><asp:Literal ID="litRecoverName" runat="server"></asp:Literal></strong>
                                </div>
                                <div class="small text-muted">
                                    <i class="bi bi-info-circle me-1"></i> Current Injury: 
                                    <span class="text-danger fw-bold"><asp:Literal ID="litCurrentInjury" runat="server"></asp:Literal></span>
                                </div>
                                <asp:HiddenField ID="hfInjID" runat="server" />
                            </div>
                            
                            <asp:Button ID="btnMarkRecovered" runat="server" Text="Mark as Fully Recovered" CssClass="btn btn-success btn-custom w-100 shadow-sm" OnClick="btnMarkRecovered_Click" />
                        </asp:Panel>
                    </div>
                </div>
            </div>
            
            <div class="text-center mt-5 mb-5">
                <a href="AcademyDashboard.aspx" class="btn btn-outline-primary rounded-pill px-5 py-2 fw-bold">
                    <i class="bi bi-house-door me-2"></i> Back to Dashboard
                </a>
            </div>
        </div>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>