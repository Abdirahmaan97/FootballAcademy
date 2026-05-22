<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="FootballAcademy.Reports" EnableEventValidation="false" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Academy Reports</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap');
        
        :root {
            --navy: #0A2540;
            --royal-blue: #1E40AF;
            --sky-blue: #38BDF8;
            --pure-white: #FFFFFF;
            --gray-50: #F9FAFB;
            --gray-200: #E5E7EB;
        }

        body { 
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #0A2540 0%, #1E40AF 100%); 
            background-attachment: fixed;
            min-height: 100vh;
            padding: 20px; 
            color: var(--navy);
        }

        /* Card Style */
        .report-header, .table-container { 
            background: rgba(255, 255, 255, 0.98); 
            border-radius: 20px; 
            padding: 25px; 
            box-shadow: 0 20px 40px rgba(0,0,0,0.2); 
            border: 1px solid rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(10px);
        }

        .header-title {
            color: var(--pure-white);
            text-shadow: 0 2px 4px rgba(0,0,0,0.2);
        }

        /* Button Group Custom */
        .btn-group-custom { display: flex; flex-wrap: wrap; gap: 12px; }
        .btn-group-custom .btn { 
            border-radius: 12px; 
            padding: 12px 24px; 
            font-weight: 700; 
            transition: all 0.3s; 
            flex: 1 1 auto;
            border: none;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        
        .btn-group-custom .btn:hover { transform: translateY(-3px); box-shadow: 0 5px 15px rgba(0,0,0,0.1); }

        /* Dashboard Button */
        .btn-dashboard {
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.3);
            color: white;
            border-radius: 12px;
            padding: 10px 20px;
            transition: all 0.3s;
        }
        .btn-dashboard:hover { background: white; color: var(--royal-blue); }

        /* Table Design */
        .table { margin-bottom: 0; border-radius: 12px; overflow: hidden; }
        .table thead th { 
            background: var(--gray-50); 
            color: var(--navy); 
            text-transform: uppercase; 
            font-size: 12px; 
            letter-spacing: 1px; 
            padding: 15px;
            border: none;
        }
        .table tbody td { padding: 15px; color: #4B5563; font-weight: 500; border-bottom: 1px solid var(--gray-200); }

        /* Print Mode */
        @media print {
            body { background: white !important; padding: 0; }
            .no-print { display: none !important; }
            .table-container { box-shadow: none; border: none; padding: 0; }
            #printableArea { visibility: visible; width: 100%; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

        <div class="container py-4">
            <div class="d-flex flex-column flex-md-row justify-content-between align-items-center mb-5 gap-3">
                <div class="header-title">
                    <h2 class="fw-800 m-0"><i class="bi bi-file-earmark-bar-graph-fill me-2"></i>Academy Reports</h2>
                    <p class="opacity-75 small m-0 text-white">Generate and export system data</p>
                </div>
                <div class="no-print w-100 w-md-auto">
                    <a href="AcademyDashboard.aspx" class="btn btn-dashboard w-100">
                        <i class="bi bi-house-door-fill me-2"></i>Dashboard
                    </a>
                </div>
            </div>

            <div class="report-header shadow-sm mb-4 no-print border-0">
                <h6 class="fw-bold text-secondary mb-3"><i class="bi bi-filter-left me-2"></i>SELECT REPORT TYPE:</h6>
                <div class="btn-group-custom">
                    <asp:LinkButton ID="btnPlayersReport" runat="server" CssClass="btn btn-primary" OnClick="btnPlayersReport_Click">
                        <i class="bi bi-people-fill"></i> Players
                    </asp:LinkButton>
                    <asp:LinkButton ID="btnCoachesReport" runat="server" CssClass="btn btn-success" OnClick="btnCoachesReport_Click">
                        <i class="bi bi-person-badge-fill"></i> Coaches
                    </asp:LinkButton>
                    <asp:LinkButton ID="btnStaffReport" runat="server" CssClass="btn btn-warning text-dark" OnClick="btnStaffReport_Click">
                        <i class="bi bi-briefcase-fill"></i> Staff
                    </asp:LinkButton>
                </div>
            </div>

            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                <ContentTemplate>
                    <div id="printableArea" class="table-container shadow-sm">
                        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center mb-4 gap-3 border-bottom pb-3">
                            <h4 class="fw-800 text-primary mb-0">
                                <asp:Literal ID="litReportTitle" runat="server" Text="Fadlan dooro report kor ku xusan"></asp:Literal>
                            </h4>
                            <div class="no-print d-flex gap-2 justify-content-center">
                                <asp:LinkButton ID="btnExportExcel" runat="server" CssClass="btn btn-outline-success fw-bold px-3" OnClick="btnExportExcel_Click" Visible="false">
                                    <i class="bi bi-file-earmark-excel-fill me-1"></i> Export Excel
                                </asp:LinkButton>
                                <button type="button" id="btnPrint" runat="server" visible="false" class="btn btn-dark fw-bold px-3" onclick="window.print();">
                                    <i class="bi bi-printer-fill me-1"></i> Print Report
                                </button>
                            </div>
                        </div>
                        
                        <div class="table-responsive">
                            <asp:GridView ID="gvReports" runat="server" CssClass="table table-hover align-middle mb-0" GridLines="None" AutoGenerateColumns="true">
                                <HeaderStyle CssClass="table-light" />
                            </asp:GridView>
                        </div>
                        
                        <asp:PlaceHolder ID="phEmpty" runat="server" Visible='<%# gvReports.Rows.Count == 0 %>'>
                            <div class="text-center py-5 text-muted opacity-50">
                                <i class="bi bi- clipboard2-data display-1"></i>
                                <p class="mt-3 fs-5">No data selected yet. Please click a button above.</p>
                            </div>
                        </asp:PlaceHolder>
                    </div>
                </ContentTemplate>
                <Triggers>
                    <asp:PostBackTrigger ControlID="btnExportExcel" />
                </Triggers>
            </asp:UpdatePanel>
        </div>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>