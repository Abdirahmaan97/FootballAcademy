<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AcademyNotification.aspx.cs" Inherits="FootballAcademy.AcademyNotification" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Academy Broadcast | Super Admin</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        :root {
            --primary-blue: #0056b3; /* Midabka Login-ka */
            --bg-light: #f4f7f6;
        }

        body { background-color: var(--bg-light); font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        
        .admin-header {
            background: var(--primary-blue);
            padding: 2.5rem 1rem; border-radius: 0 0 20px 20px; color: white; margin-bottom: 2rem;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            position: relative;
        }

        .back-link {
            position: absolute;
            top: 20px;
            left: 20px;
            color: white;
            text-decoration: none;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 5px;
            transition: 0.3s;
            background: rgba(255,255,255,0.1);
            padding: 8px 15px;
            border-radius: 8px;
        }

        .back-link:hover {
            background: rgba(255,255,255,0.2);
            color: white;
        }

        /* Mobile Adjustments */
        @media (max-width: 768px) {
            .admin-header { padding: 3.5rem 1rem 1.5rem; }
            .admin-header h1 { font-size: 1.5rem; }
            .col-md-7 { border-left: none !important; border-top: 1px solid #e2e8f0; padding-top: 2rem; margin-top: 1rem; }
            .back-link { top: 10px; left: 10px; font-size: 0.8rem; }
        }

        .list-container {
            max-height: 400px; overflow-y: auto; border: 1px solid #dee2e6;
            border-radius: 12px; padding: 15px; background: #ffffff;
        }

        .custom-cbl { padding-left: 0; }
        .custom-cbl label { margin-left: 12px; cursor: pointer; font-weight: 500; color: #334155; display: inline-block; }
        .custom-cbl input { transform: scale(1.2); accent-color: var(--primary-blue); }
        .custom-cbl li { list-style: none; margin-bottom: 8px; padding: 8px; border-radius: 8px; transition: 0.2s; border-bottom: 1px solid #f1f5f9; }
        .custom-cbl li:hover { background-color: #e7f1ff; }

        .btn-primary { background-color: var(--primary-blue); border: none; }
        .btn-primary:hover { background-color: #004494; }
        .btn-outline-primary { color: var(--primary-blue); border-color: var(--primary-blue); }
        .btn-outline-primary:hover { background-color: var(--primary-blue); color: white; }
        
        .card { border-radius: 20px; }
        .form-control:focus { border-color: var(--primary-blue); box-shadow: 0 0 0 0.25rem rgba(0, 86, 179, 0.25); }
    </style>
    <script type="text/javascript">
        function toggleAll(source) {
            var cbl = document.getElementById('<%= cblAcademies.ClientID %>');
            var checkboxes = cbl.getElementsByTagName('input');
            for (var i = 0; i < checkboxes.length; i++) {
                checkboxes[i].checked = source;
            }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="admin-header text-center shadow">
            <a href="SuperAdmin.aspx" class="back-link">
                <i class="bi bi-arrow-left"></i> Back to Dashboard
            </a>
            <h1 class="fw-bold text-white"><i class="bi bi-megaphone-fill me-2"></i> Academy Broadcast Center</h1>
            <p class="text-white opacity-75">U dir ogeysiisyo muhiim ah dhammaan Academy-yada diwaangashan</p>
        </div>

        <div class="container mb-5">
            <div class="row justify-content-center">
                <div class="col-12 col-xl-11">
                    <div class="card border-0 shadow-sm p-3 p-md-4">
                        <div class="row g-4 g-lg-5">
                            <div class="col-12 col-md-5">
                                <div class="d-flex flex-wrap justify-content-between align-items-center mb-3">
                                    <h5 class="fw-bold text-dark mb-2">Select Academies</h5>
                                    <div class="btn-group mb-2 shadow-sm">
                                        <button type="button" class="btn btn-sm btn-outline-primary" onclick="toggleAll(true)">Select All</button>
                                        <button type="button" class="btn btn-sm btn-outline-danger" onclick="toggleAll(false)">Clear</button>
                                    </div>
                                </div>
                                <div class="list-container shadow-sm">
                                    <asp:CheckBoxList ID="cblAcademies" runat="server" CssClass="custom-cbl" RepeatLayout="UnorderedList">
                                    </asp:CheckBoxList>
                                    <asp:Literal ID="litNoData" runat="server" Visible="false">
                                        <div class="text-center py-5 text-muted">No academies found in the system.</div>
                                    </asp:Literal>
                                </div>
                                <div class="alert alert-primary mt-3 py-2 small border-0 d-flex align-items-center shadow-sm" style="background-color: #e7f1ff; color: #0056b3;">
                                    <i class="bi bi-info-circle-fill me-2 fs-5"></i>
                                    <span>Kaliya Academy-yada leh email sax ah ayaa halkan ka muuqda.</span>
                                </div>
                            </div>

                            <div class="col-12 col-md-7 border-start" style="border-left: 1px solid #eee !important;">
                                <h5 class="fw-bold text-dark mb-4">Compose Message</h5>
                                <div class="mb-3">
                                    <label class="form-label small fw-bold text-uppercase text-muted">Subject</label>
                                    <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control form-control-lg border-2" placeholder="Ciwaanka fariinta..."></asp:TextBox>
                                </div>
                                <div class="mb-4">
                                    <label class="form-label small fw-bold text-uppercase text-muted">Message Body</label>
                                    <asp:TextBox ID="txtBody" runat="server" TextMode="MultiLine" Rows="8" CssClass="form-control border-2" placeholder="Halkan ku qor fariintaada..."></asp:TextBox>
                                </div>
                                <asp:Button ID="btnSend" runat="server" Text="🚀 Broadcast to Selected" 
                                    CssClass="btn btn-primary btn-lg w-100 fw-bold shadow py-3" OnClick="btnSend_Click" />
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