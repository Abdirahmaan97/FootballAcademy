<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="linupnotfication.aspx.cs" Inherits="FootballAcademy.linupnotfication_aspx" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Player Notifications | Academy Pro</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        body { background-color: #f4f7fa; font-family: 'Inter', sans-serif; }
        
        .main-header {
            background: linear-gradient(135deg, #0d6efd 0%, #003d99 100%);
            padding: 2rem; border-radius: 12px; color: white; margin-bottom: 2rem;
        }

        /* Mobile adjustments */
        @media (max-width: 768px) {
            .main-header {
                padding: 1.5rem;
                flex-direction: column;
                text-align: center;
            }
            .main-header .btn {
                margin-top: 15px;
                width: 100%;
            }
            .col-md-7 {
                border-start: none !important;
                border-top: 1px solid #dee2e6;
                padding-top: 2rem;
                padding-left: 0.75rem !important;
            }
        }

        .player-list-box {
            max-height: 300px; overflow-y: auto; border: 1px solid #dee2e6;
            border-radius: 8px; padding: 15px; background: #ffffff;
        }
        
        .custom-cbl { padding-left: 0; }
        .custom-cbl label { margin-left: 10px; cursor: pointer; font-weight: 500; }
        .custom-cbl input { cursor: pointer; transform: scale(1.2); }
        .custom-cbl li { list-style: none; margin-bottom: 8px; border-bottom: 1px solid #f8f9fa; padding-bottom: 5px; }
    </style>
    <script type="text/javascript">
        function checkAll(check) {
            var cbl = document.getElementById('<%= cblPlayers.ClientID %>');
            var checkboxes = cbl.getElementsByTagName('input');
            for (var i = 0; i < checkboxes.length; i++) {
                checkboxes[i].checked = check;
            }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container py-3 py-md-5">
            <div class="main-header d-flex justify-content-between align-items-center shadow-sm">
                <div>
                    <h2 class="fw-bold mb-1"><i class="bi bi-megaphone-fill me-2"></i> Broadcast Center</h2>
                    <p class="mb-0 opacity-75">Academy: <asp:Label ID="lblAcademyName" runat="server" Font-Bold="true"></asp:Label></p>
                </div>
                <asp:LinkButton ID="btnBackHome" runat="server" CssClass="btn btn-light shadow-sm px-4 rounded-pill" OnClick="btnBackHome_Click">
                    <i class="bi bi-house-door"></i> Dashboard
                </asp:LinkButton>
            </div>

            <div class="row justify-content-center">
                <div class="col-12 col-xl-11">
                    <div class="card shadow-sm border-0 p-3 p-md-4">
                        <div class="row g-4">
                            <div class="col-12 col-md-5">
                                <div class="d-flex justify-content-between align-items-center mb-2">
                                    <label class="fw-bold text-dark">Select Recipients</label>
                                    <div>
                                        <button type="button" class="btn btn-sm btn-link p-0 text-decoration-none" onclick="checkAll(true)">Select All</button>
                                        <span class="text-muted mx-1">|</span>
                                        <button type="button" class="btn btn-sm btn-link p-0 text-danger text-decoration-none" onclick="checkAll(false)">Clear</button>
                                    </div>
                                </div>
                                <div class="player-list-box shadow-sm">
                                    <asp:CheckBoxList ID="cblPlayers" runat="server" CssClass="custom-cbl" RepeatLayout="UnorderedList">
                                    </asp:CheckBoxList>
                                    <asp:Literal ID="litNoPlayers" runat="server" Visible="false">
                                        <div class="text-muted small text-center mt-3">No active players available.</div>
                                    </asp:Literal>
                                </div>
                                <div class="alert alert-warning mt-3 py-2 border-0 small">
                                    <i class="bi bi-info-circle me-1"></i> Injured players are automatically excluded.
                                </div>
                            </div>

                            <div class="col-12 col-md-7 border-start ps-md-4">
                                <div class="mb-3">
                                    <label class="form-label fw-bold">Message Subject</label>
                                    <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control form-control-lg bg-light border-0" placeholder="e.g. Match Session Changed"></asp:TextBox>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label fw-bold">Message Content</label>
                                    <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="7" CssClass="form-control bg-light border-0" placeholder="Enter your update here..."></asp:TextBox>
                                </div>
                                <asp:Button ID="btnSendSelected" runat="server" Text="🚀 Send to Selected Players" 
                                    CssClass="btn btn-primary w-100 py-3 fw-bold rounded-3 shadow-sm mt-2" OnClick="btnSendSelected_Click" />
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