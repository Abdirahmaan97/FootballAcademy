<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Attendance.aspx.cs" Inherits="FootballAcademy.Attendance" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Advanced Attendance | Academy System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        body { background-color: #f4f7f6; font-family: 'Poppins', sans-serif; }
        .card { border: none; border-radius: 12px; box-shadow: 0 5px 15px rgba(0,0,0,0.05); }
        .nav-tabs .nav-link { color: #495057; font-weight: 500; border: none; cursor: pointer; }
        .nav-tabs .nav-link.active { color: #0d6efd; border-bottom: 3px solid #0d6efd; background: none; }
        .badge-present { background-color: #d1e7dd; color: #0f5132; padding: 6px 12px; border-radius: 20px; font-size: 0.8rem; font-weight: 600; }
        .badge-absent { background-color: #f8d7da; color: #842029; padding: 6px 12px; border-radius: 20px; font-size: 0.8rem; font-weight: 600; }
        .filter-label { font-size: 0.75rem; font-weight: 700; color: #6c757d; text-transform: uppercase; margin-bottom: 4px; display: block; }
        
        /* Table responsive fix */
        .table-responsive { border-radius: 12px; }

        @media (max-width: 768px) {
            .h2 { font-size: 1.5rem; }
            .btn-back { width: 100%; margin-top: 10px; }
        }

        @media print {
            .col-lg-5, .btn-group, .btn-outline-dark, .form-select, .filter-label, .btn-primary {
                display: none !important;
            }
            .col-lg-7 { width: 100% !important; }
            .card { box-shadow: none !important; border: 1px solid #ddd !important; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container py-3 py-md-4">
            <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center mb-4">
                <div class="mb-2 mb-md-0 text-center text-md-start">
                    <h2 class="fw-bold mb-0 text-dark">Attendance Center</h2>
                    <p class="text-muted small">Real-time training and match tracking</p>
                </div>
                <asp:LinkButton ID="btnBackHome" runat="server" CssClass="btn btn-outline-dark rounded-pill px-4 btn-back" OnClick="btnBackHome_Click">
                    <i class="bi bi-house-door me-1"></i> Dashboard
                </asp:LinkButton>
            </div>

            <div class="row g-4">
                <div class="col-12 col-lg-5">
                    <div class="card h-100">
                        <div class="card-body p-3 p-md-4">
                            <h5 class="fw-bold mb-3 text-primary"><i class="bi bi-calendar-check me-2"></i>Take Attendance</h5>
                            
                            <ul class="nav nav-tabs mb-3 flex-nowrap">
                                <li class="nav-item flex-fill text-center">
                                    <asp:LinkButton ID="lnkTabTraining" runat="server" CssClass="nav-link active w-100" OnClick="SwitchType_Click" CommandArgument="Training">
                                        <i class="bi bi-trophy me-1"></i> Training
                                    </asp:LinkButton>
                                </li>
                                <li class="nav-item flex-fill text-center">
                                    <asp:LinkButton ID="lnkTabMatch" runat="server" CssClass="nav-link w-100" OnClick="SwitchType_Click" CommandArgument="Match">
                                        <i class="bi bi-pci-card me-1"></i> Match
                                    </asp:LinkButton>
                                </li>
                            </ul>

                            <asp:HiddenField ID="hfCurrentType" runat="server" Value="Training" />

                            <div class="alert alert-info border-0 small py-2 text-center">
                                <i class="bi bi-info-circle me-1"></i> Currently marking: <strong><asp:Literal ID="litCurrentType" runat="server" Text="Training"></asp:Literal></strong>
                            </div>

                            <div class="table-responsive">
                                <asp:GridView ID="gvTakeAttendance" runat="server" AutoGenerateColumns="False" CssClass="table align-middle" GridLines="None">
                                    <Columns>
                                        <asp:TemplateField HeaderText="Player">
                                            <ItemTemplate>
                                                <div class="fw-semibold text-dark small mag-name"><%# Eval("FullName") %></div>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Status" ItemStyle-HorizontalAlign="Right">
                                            <ItemTemplate>
                                                <asp:HiddenField ID="hfPlayerID" runat="server" Value='<%# Eval("PlayerID") %>' />
                                                <asp:RadioButtonList ID="rblStatus" runat="server" RepeatDirection="Horizontal" CssClass="btn-group border-0">
                                                    <asp:ListItem Value="Present" Selected="True">&nbsp;P&nbsp;</asp:ListItem>
                                                    <asp:ListItem Value="Absent">&nbsp;A&nbsp;</asp:ListItem>
                                                </asp:RadioButtonList>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>
                            </div>
                            
                            <asp:Button ID="btnSaveAttendance" runat="server" Text="Submit Records" CssClass="btn btn-primary w-100 rounded-pill fw-bold py-2 mt-3" OnClick="btnSaveAttendance_Click" />
                        </div>
                    </div>
                </div>

                <div class="col-12 col-lg-7">
                    <div class="card h-100">
                        <div class="card-header bg-white py-3 border-0">
                            <div class="d-flex flex-column flex-sm-row justify-content-between align-items-sm-center mb-3">
                                <h6 class="fw-bold mb-2 mb-sm-0 text-dark">Attendance History: <asp:Literal ID="litReportHeading" runat="server" Text="Training"></asp:Literal></h6>
                                <div class="btn-group shadow-sm">
                                    <asp:LinkButton ID="btnExcel" runat="server" CssClass="btn btn-sm btn-outline-success" OnClick="btnExcel_Click">
                                        <i class="bi bi-file-earmark-excel me-1"></i> Excel
                                    </asp:LinkButton>
                                    <button type="button" class="btn btn-sm btn-outline-primary" onclick="window.print();">
                                        <i class="bi bi-printer me-1"></i> Print
                                    </button>
                                </div>
                            </div>
                            <div class="row g-2">
                                <div class="col-12 col-md-4">
                                    <span class="filter-label">Week Range</span>
                                    <asp:DropDownList ID="ddlWeek" runat="server" CssClass="form-select form-select-sm shadow-sm" AutoPostBack="true" OnSelectedIndexChanged="FilterChanged">
                                        <asp:ListItem Value="0">-- All Weeks --</asp:ListItem>
                                        <asp:ListItem Value="1">Week 1 (1-7)</asp:ListItem>
                                        <asp:ListItem Value="2">Week 2 (8-14)</asp:ListItem>
                                        <asp:ListItem Value="3">Week 3 (15-21)</asp:ListItem>
                                        <asp:ListItem Value="4">Week 4 (22-End)</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                <div class="col-12 col-md-4">
                                    <span class="filter-label">Month</span>
                                    <asp:DropDownList ID="ddlMonth" runat="server" CssClass="form-select form-select-sm shadow-sm" AutoPostBack="true" OnSelectedIndexChanged="FilterChanged">
                                        <asp:ListItem Value="1">January</asp:ListItem>
                                        <asp:ListItem Value="2">February</asp:ListItem>
                                        <asp:ListItem Value="3">March</asp:ListItem>
                                        <asp:ListItem Value="4">April</asp:ListItem>
                                        <asp:ListItem Value="5">May</asp:ListItem>
                                        <asp:ListItem Value="6">June</asp:ListItem>
                                        <asp:ListItem Value="7">July</asp:ListItem>
                                        <asp:ListItem Value="8">August</asp:ListItem>
                                        <asp:ListItem Value="9">September</asp:ListItem>
                                        <asp:ListItem Value="10">October</asp:ListItem>
                                        <asp:ListItem Value="11">November</asp:ListItem>
                                        <asp:ListItem Value="12">December</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                <div class="col-12 col-md-4">
                                    <span class="filter-label">Year</span>
                                    <asp:DropDownList ID="ddlYear" runat="server" CssClass="form-select form-select-sm shadow-sm" AutoPostBack="true" OnSelectedIndexChanged="FilterChanged">
                                        <asp:ListItem Value="2025">2025</asp:ListItem>
                                        <asp:ListItem Value="2026">2026</asp:ListItem>
                                        <asp:ListItem Value="2027">2027</asp:ListItem>
                                        <asp:ListItem Value="2028">2028</asp:ListItem>
                                        <asp:ListItem Value="2029">2029</asp:ListItem>
                                        <asp:ListItem Value="2030">2030</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <asp:Panel ID="pnlTraining" runat="server" Visible="true">
                                    <asp:GridView ID="gvTrainingReport" runat="server" AutoGenerateColumns="False" CssClass="table table-hover align-middle" GridLines="None">
                                        <Columns>
                                            <asp:TemplateField HeaderText="Day & Date">
                                                <ItemTemplate>
                                                    <div class="fw-bold text-primary small"><%# Eval("AttendanceDate", "{0:dddd}") %></div>
                                                    <div class="text-muted text-uppercase" style="font-size: 0.65rem;"><%# Eval("AttendanceDate", "{0:dd MMM yyyy}") %></div>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="FullName" HeaderText="Player Name" ItemStyle-CssClass="fw-semibold small" />
                                            <asp:TemplateField HeaderText="Status" ItemStyle-HorizontalAlign="Right">
                                                <ItemTemplate>
                                                    <span class='<%# Eval("Status").ToString() == "Present" ? "badge-present" : "badge-absent" %>'>
                                                        <%# Eval("Status") %>
                                                    </span>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>
                                </asp:Panel>

                                <asp:Panel ID="pnlMatch" runat="server" Visible="false">
                                    <asp:GridView ID="gvMatchReport" runat="server" AutoGenerateColumns="False" CssClass="table table-hover align-middle" GridLines="None">
                                        <Columns>
                                            <asp:TemplateField HeaderText="Day & Date">
                                                <ItemTemplate>
                                                    <div class="fw-bold text-dark small"><%# Eval("AttendanceDate", "{0:dddd}") %></div>
                                                    <div class="text-muted text-uppercase" style="font-size: 0.65rem;"><%# Eval("AttendanceDate", "{0:dd MMM yyyy}") %></div>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="FullName" HeaderText="Player Name" ItemStyle-CssClass="fw-semibold small" />
                                            <asp:TemplateField HeaderText="Status" ItemStyle-HorizontalAlign="Right">
                                                <ItemTemplate>
                                                    <span class='<%# Eval("Status").ToString() == "Present" ? "badge-present" : "badge-absent" %>'>
                                                        <%# Eval("Status") %>
                                                    </span>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>
                                </asp:Panel>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>