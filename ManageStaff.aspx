<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageStaff.aspx.cs" Inherits="FootballAcademy.ManageStaff" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Manage Staff</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap');
        
        :root {
            --navy: #0A2540;
            --royal-blue: #1E40AF;
            --sky-blue: #38BDF8;
            --pure-white: #FFFFFF;
            --gray-50: #F9FAFB;
            --gray-200: #E5E7EB;
            --warning-gold: #fbc02d;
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
        .manage-card, .card-custom-panel { 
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

        /* Search Box */
        .search-container { width: 100%; max-width: 400px; margin-bottom: 25px; }
        .input-group { border-radius: 12px; overflow: hidden; border: none; box-shadow: 0 8px 15px rgba(0,0,0,0.1); }
        .input-group-text { background: var(--sky-blue); color: white; border: none; }
        .form-control { border: none; padding: 12px; font-weight: 500; }
        .form-control:focus { box-shadow: none; background: var(--gray-50); }

        /* Table Design */
        .table thead th { 
            background: var(--gray-50); 
            color: var(--navy); 
            text-transform: uppercase; 
            font-size: 12px; 
            letter-spacing: 1px; 
            padding: 15px;
            border: none;
        }
        .table tbody td { padding: 15px; border-bottom: 1px solid var(--gray-200); color: #4B5563; font-weight: 500; }
        .table-hover tbody tr:hover { background-color: rgba(56, 189, 248, 0.05); }

        /* Button Styling */
        .btn-dashboard {
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.3);
            color: white;
            border-radius: 10px;
            transition: all 0.3s;
        }
        .btn-dashboard:hover {
            background: white;
            color: var(--royal-blue);
            transform: translateY(-2px);
        }

        .table-responsive-fix {
            overflow-x: auto;
            border-radius: 15px;
        }

        .card-custom-panel {
            border-left: 5px solid var(--warning-gold); /* Yellow accent for staff */
            margin-bottom: 30px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <div class="container-fluid container-lg py-4">
            
            <div class="d-flex flex-column flex-md-row justify-content-between align-items-center mb-5 gap-3">
                <div class="header-title text-center text-md-start">
                    <h2 class="fw-800 m-0 text-white"><i class="bi bi-briefcase-fill me-2 text-warning"></i>Staff Management</h2>
                    <p class="opacity-75 small m-0 text-white">Administration and support team directory</p>
                </div>
                <a href="AcademyDashboard.aspx" class="btn btn-dashboard px-4 py-2">
                    <i class="bi bi-arrow-left-circle me-2"></i>Back to Dashboard
                </a>
            </div>

            <div class="d-flex justify-content-center justify-content-md-end">
                <div class="search-container">
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-search"></i></span>
                        <asp:TextBox ID="txtSearchStaff" runat="server" CssClass="form-control" 
                            placeholder="Search by phone number..." AutoPostBack="true" 
                            OnTextChanged="txtSearchStaff_TextChanged"></asp:TextBox>
                    </div>
                </div>
            </div>

            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                <ContentTemplate>
                    <asp:Panel ID="pnlEdit" runat="server" CssClass="card-custom-panel" Visible="false">
                        <h5 class="fw-bold mb-4 text-dark"><i class="bi bi-pencil-square me-2 text-warning"></i>Update Staff Member</h5>
                        <asp:HiddenField ID="hfID" runat="server" />
                        <div class="row g-3">
                            <div class="col-12 col-md-3">
                                <label class="form-label small fw-bold text-secondary">Full Name</label>
                                <asp:TextBox ID="txtName" runat="server" CssClass="form-control bg-light"></asp:TextBox>
                            </div>
                            <div class="col-12 col-md-3">
                                <label class="form-label small fw-bold text-secondary">Job Title</label>
                                <asp:TextBox ID="txtJob" runat="server" CssClass="form-control bg-light"></asp:TextBox>
                            </div>
                            <div class="col-12 col-sm-6 col-md-2">
                                <label class="form-label small fw-bold text-secondary">Phone</label>
                                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control bg-light"></asp:TextBox>
                            </div>
                            <div class="col-12 col-sm-6 col-md-2">
                                <label class="form-label small fw-bold text-secondary">Email</label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control bg-light" TextMode="Email"></asp:TextBox>
                            </div>
                            <div class="col-12 col-md-2 d-grid align-items-end">
                                <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="btn btn-warning w-100 fw-bold shadow-sm py-2" OnClick="btnUpdate_Click" />
                            </div>
                        </div>
                    </asp:Panel>

                    <div class="manage-card">
                        <div class="table-responsive-fix">
                            <asp:GridView ID="gvStaff" runat="server" AutoGenerateColumns="False" 
                                CssClass="table table-hover align-middle mb-0" OnRowCommand="gv_RowCommand" 
                                DataKeyNames="StaffID" GridLines="None">
                                <Columns>
                                    <asp:BoundField DataField="FullName" HeaderText="Employee Name" HeaderStyle-CssClass="ps-4" ItemStyle-CssClass="ps-4 fw-bold" />
                                    <asp:BoundField DataField="JobTitle" HeaderText="Job Role" ItemStyle-CssClass="text-primary fw-medium" />
                                    <asp:BoundField DataField="Phone" HeaderText="Contact" ItemStyle-CssClass="d-none d-sm-table-cell" HeaderStyle-CssClass="d-none d-sm-table-cell" />
                                    <asp:BoundField DataField="Email" HeaderText="Email Address" ItemStyle-CssClass="d-none d-md-table-cell" HeaderStyle-CssClass="d-none d-md-table-cell" />
                                    <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="text-end pe-4" ItemStyle-CssClass="text-end pe-4">
                                        <ItemTemplate>
                                            <div class="d-inline-flex gap-2">
                                                <asp:LinkButton runat="server" CommandName="EditRow" CommandArgument='<%# Eval("StaffID") %>' CssClass="btn btn-sm btn-info text-white shadow-sm" style="border-radius: 8px;"><i class="bi bi-pencil-fill"></i></asp:LinkButton>
                                                <asp:LinkButton runat="server" CommandName="DeleteRow" CommandArgument='<%# Eval("StaffID") %>' CssClass="btn btn-sm btn-danger shadow-sm" style="border-radius: 8px;" OnClientClick="return confirm('Ma hubaal inaad tirtirto shaqaalahan?');"><i class="bi bi-trash3-fill"></i></asp:LinkButton>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataTemplate>
                                    <div class="text-center p-5 text-muted">
                                        <i class="bi bi-person-workspace display-4 mb-3 d-block"></i>
                                        Shaqaale xogtiisa lama helin.
                                    </div>
                                </EmptyDataTemplate>
                            </asp:GridView>
                        </div>
                    </div>
                </ContentTemplate>
                <Triggers>
                    <asp:AsyncPostBackTrigger ControlID="txtSearchStaff" EventName="TextChanged" />
                </Triggers>
            </asp:UpdatePanel>
        </div>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>