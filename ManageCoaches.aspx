<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageCoaches.aspx.cs" Inherits="FootballAcademy.ManageCoaches" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Manage Coaches</title>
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
            border-left: 5px solid #198754; /* Green accent for coaches */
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
                    <h2 class="fw-800 m-0 text-white"><i class="bi bi-person-badge-fill me-2"></i>Manage Coaches</h2>
                    <p class="opacity-75 small m-0 text-white">View and update academy coaching staff</p>
                </div>
                <a href="AcademyDashboard.aspx" class="btn btn-dashboard px-4 py-2">
                    <i class="bi bi-arrow-left-circle me-2"></i>Back to Dashboard
                </a>
            </div>

            <div class="d-flex justify-content-center justify-content-md-end">
                <div class="search-container">
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-search"></i></span>
                        <asp:TextBox ID="txtSearchCoach" runat="server" CssClass="form-control" 
                            placeholder="Search by phone number..." AutoPostBack="true" 
                            OnTextChanged="txtSearchCoach_TextChanged"></asp:TextBox>
                    </div>
                </div>
            </div>

            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                <ContentTemplate>
                    <asp:Panel ID="pnlEdit" runat="server" CssClass="card-custom-panel" Visible="false">
                        <h5 class="fw-bold mb-4 text-success"><i class="bi bi-pencil-square me-2"></i>Update Coach Information</h5>
                        <asp:HiddenField ID="hfID" runat="server" />
                        <div class="row g-3">
                            <div class="col-12 col-md-3">
                                <label class="fw-bold small text-secondary">Full Name</label>
                                <asp:TextBox ID="txtName" runat="server" CssClass="form-control bg-light"></asp:TextBox>
                            </div>
                            <div class="col-12 col-md-2">
                                <label class="fw-bold small text-secondary">Specialty</label>
                                <asp:TextBox ID="txtSpec" runat="server" CssClass="form-control bg-light"></asp:TextBox>
                            </div>
                            <div class="col-12 col-md-2">
                                <label class="fw-bold small text-secondary">Phone</label>
                                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control bg-light"></asp:TextBox>
                            </div>
                            <div class="col-12 col-md-3">
                                <label class="fw-bold small text-secondary">Email</label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control bg-light" TextMode="Email"></asp:TextBox>
                            </div>
                            <div class="col-12 col-md-2 d-grid d-md-flex align-items-end gap-2">
                                <asp:Button ID="btnUpdate" runat="server" Text="Save" CssClass="btn btn-success px-4 fw-bold shadow-sm" OnClick="btnUpdate_Click" />
                            </div>
                        </div>
                    </asp:Panel>

                    <div class="manage-card">
                        <div class="table-responsive-fix">
                            <asp:GridView ID="gvCoaches" runat="server" AutoGenerateColumns="False" 
                                CssClass="table table-hover align-middle mb-0" OnRowCommand="gv_RowCommand" 
                                DataKeyNames="CoachID" GridLines="None">
                                <Columns>
                                    <asp:BoundField DataField="FullName" HeaderText="Coach Name" HeaderStyle-CssClass="ps-4" ItemStyle-CssClass="ps-4 fw-bold" />
                                    <asp:BoundField DataField="Specialization" HeaderText="Specialty" ItemStyle-CssClass="text-primary fw-medium" />
                                    <asp:BoundField DataField="Phone" HeaderText="Phone" />
                                    <asp:BoundField DataField="Email" HeaderText="Email Address" HeaderStyle-CssClass="d-none d-lg-table-cell" ItemStyle-CssClass="d-none d-lg-table-cell" />
                                    <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="text-end pe-4" ItemStyle-CssClass="text-end pe-4">
                                        <ItemTemplate>
                                            <div class="d-inline-flex gap-2">
                                                <asp:LinkButton runat="server" CommandName="EditRow" CommandArgument='<%# Eval("CoachID") %>' CssClass="btn btn-sm btn-info text-white shadow-sm" style="border-radius: 8px;"><i class="bi bi-pencil-fill"></i></asp:LinkButton>
                                                <asp:LinkButton runat="server" CommandName="DeleteRow" CommandArgument='<%# Eval("CoachID") %>' CssClass="btn btn-sm btn-danger shadow-sm" style="border-radius: 8px;" OnClientClick="return confirm('Ma tirtirtaa macallinkan?');"><i class="bi bi-trash3-fill"></i></asp:LinkButton>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataTemplate>
                                    <div class="text-center p-5 text-muted">
                                        <i class="bi bi-person-x-fill display-4 mb-3 d-block"></i>
                                        Ma jiraan macallimiin diiwaangashan.
                                    </div>
                                </EmptyDataTemplate>
                            </asp:GridView>
                        </div>
                    </div>
                </ContentTemplate>
                <Triggers>
                    <asp:AsyncPostBackTrigger ControlID="txtSearchCoach" EventName="TextChanged" />
                </Triggers>
            </asp:UpdatePanel>
        </div>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>