using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FootballAcademy
{
    public partial class SuperAdmin : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;
        public string AcademyLabels = "";
        public string AcademyDataCount = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "SuperAdmin")
            {
                Response.Redirect("Login.aspx");
            }

            if (Request.Form["__EVENTTARGET"] == "MarkAsRead")
            {
                int msgId = Convert.ToInt32(Request.Form["__EVENTARGUMENT"]);
                MarkAsRead(msgId);
            }
            if (!IsPostBack)
            {
                GetPendingCount();
                LoadStats();
                UpdateNotificationBadge(); // Soo bandhig tirada fariimaha cusub
            }
        }

        protected void btnShowDash_Click(object sender, EventArgs e) { HideAll(); pnlDashboard.Visible = true; LoadStats(); }
        protected void btnShowReg_Click(object sender, EventArgs e) { HideAll(); pnlRegistration.Visible = true; }
        protected void btnShowAll_Click(object sender, EventArgs e) { HideAll(); pnlViewAll.Visible = true; LoadAcademies(); }
        protected void btnShowUsers_Click(object sender, EventArgs e) { HideAll(); pnlAccess.Visible = true; LoadCredentials(); }

        protected void btnExit_Click(object sender, EventArgs e)
        {
            Session.Abandon();
            Session.Clear();
            Response.Redirect("Login.aspx");
        }

        private void HideAll() { pnlDashboard.Visible = pnlRegistration.Visible = pnlViewAll.Visible = pnlAccess.Visible = false; }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtAcName.Text) || string.IsNullOrEmpty(txtAcUser.Text))
            {
                ShowSweetAlert("Digniin!", "Fadlan buuxi meelaha banaan!", "warning");
                return;
            }

            try
            {
                string logoPath = "~/Images/default-logo.png";
                if (fuLogo.HasFile)
                {
                    string fileName = Guid.NewGuid() + Path.GetExtension(fuLogo.FileName);
                    fuLogo.SaveAs(Server.MapPath("~/Images/") + fileName);
                    logoPath = "~/Images/" + fileName;
                }

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    SqlTransaction trans = conn.BeginTransaction();
                    try
                    {
                        string sqlAc = "INSERT INTO Academies (AcademyName, LogoPath, AcademyEmail, IsActive) OUTPUT INSERTED.AcademyID VALUES (@n, @l, @e, 1)";
                        SqlCommand cmdAc = new SqlCommand(sqlAc, conn, trans);
                        cmdAc.Parameters.AddWithValue("@n", txtAcName.Text.Trim());
                        cmdAc.Parameters.AddWithValue("@l", logoPath);
                        cmdAc.Parameters.AddWithValue("@e", txtAcEmail.Text.Trim());
                        int academyId = (int)cmdAc.ExecuteScalar();

                        string sqlUs = "INSERT INTO Users (Username, Password, Role, AcademyID) VALUES (@u, @p, 'AcademyAdmin', @aid)";
                        SqlCommand cmdUs = new SqlCommand(sqlUs, conn, trans);
                        cmdUs.Parameters.AddWithValue("@u", txtAcUser.Text.Trim());
                        cmdUs.Parameters.AddWithValue("@p", txtAcPass.Text.Trim());
                        cmdUs.Parameters.AddWithValue("@aid", academyId);
                        cmdUs.ExecuteNonQuery();

                        trans.Commit();
                        ShowSweetAlert("Guul!", "Academy-ga si guul leh ayaa loo keydiyey!", "success");
                        ClearForm();
                        LoadStats();
                    }
                    catch { trans.Rollback(); throw; }
                }
            }
            catch (Exception ex) { ShowSweetAlert("Cillad!", ex.Message, "error"); }
        }

        private void LoadAcademies()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT AcademyID, AcademyName, AcademyEmail, IsActive FROM Academies ORDER BY AcademyID DESC", conn);
                DataTable dt = new DataTable(); da.Fill(dt);
                gvAcademies.DataSource = dt; gvAcademies.DataBind();
            }
        }

        private void LoadCredentials()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT a.AcademyName, u.Username, u.Password FROM Academies a JOIN Users u ON a.AcademyID = u.AcademyID";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable(); da.Fill(dt);
                gvCredentials.DataSource = dt; gvCredentials.DataBind();
            }
        }

        protected void gvAcademies_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandArgument == null || string.IsNullOrEmpty(e.CommandArgument.ToString())) return;
            int acId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ToggleStatus")
            {
                try
                {
                    using (SqlConnection conn = new SqlConnection(connStr))
                    {
                        conn.Open();
                        // Koodkani wuxuu u rogayaa 1 -> 0 ama 0 -> 1 (NOT IsActive)
                        string sql = "UPDATE Academies SET IsActive = CASE WHEN IsActive = 1 THEN 0 ELSE 1 END WHERE AcademyID = @id";
                        SqlCommand cmd = new SqlCommand(sql, conn);
                        cmd.Parameters.AddWithValue("@id", acId);
                        cmd.ExecuteNonQuery();
                    }
                    LoadAcademies(); // Dib u soo rux Grid-ka si isbedelku u muuqdo
                    ShowSweetAlert("Guul!", "Status-ka Academy-ga waa la beddelay!", "success");
                }
                catch (Exception ex)
                {
                    ShowSweetAlert("Cillad!", "Wuu diiday inuu status-ka beddelo: " + ex.Message, "error");
                }
            }
            else if (e.CommandName == "DeleteAcademy")
            {
                try
                {
                    using (SqlConnection conn = new SqlConnection(connStr))
                    {
                        conn.Open();
                        string sql = "DELETE FROM Academies WHERE AcademyID = @id";
                        SqlCommand cmd = new SqlCommand(sql, conn);
                        cmd.Parameters.AddWithValue("@id", acId);
                        cmd.ExecuteNonQuery();
                    }
                    LoadAcademies();
                    LoadStats();
                    ShowSweetAlert("Guul!", "Academy-ga waa la tirtiray!", "success");
                }
                catch (Exception ex)
                {
                    ShowSweetAlert("Cillad!", "Database-ka ayaa diiday: " + ex.Message, "error");
                }
            }
        }

        protected void btnAcademyNotifications_Click(object sender, EventArgs e)
        {
            Response.Redirect("AcademyNotification.aspx");
        }

        private void LoadStats()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                object count = new SqlCommand("SELECT COUNT(*) FROM Academies", conn).ExecuteScalar();
                litTotalAc.Text = count != null ? count.ToString() : "0";

                string sqlChart = @"SELECT a.AcademyName, COUNT(p.PlayerID) as PCount 
                                    FROM Academies a LEFT JOIN Players p ON a.AcademyID = p.AcademyID 
                                    GROUP BY a.AcademyName";
                SqlCommand cmd = new SqlCommand(sqlChart, conn);
                SqlDataReader dr = cmd.ExecuteReader();

                List<string> labels = new List<string>();
                List<string> counts = new List<string>();

                while (dr.Read())
                {
                    labels.Add("'" + dr["AcademyName"].ToString() + "'");
                    counts.Add(dr["PCount"].ToString());
                }
                AcademyLabels = string.Join(",", labels);
                AcademyDataCount = string.Join(",", counts);
            }
        }

        private void ClearForm() { txtAcName.Text = txtAcEmail.Text = txtAcUser.Text = txtAcPass.Text = ""; }

        protected void gvAcademies_RowDeleting(object sender, GridViewDeleteEventArgs e) { }

        private void ShowSweetAlert(string title, string msg, string icon)
        {
            // Icon: success, error, warning, info
            string script = $@"
        Swal.fire({{
            title: '{title}',
            text: '{msg}',
            icon: '{icon}',
            showConfirmButton: true,
            timer: 3000,
            customClass: {{
                popup: 'rounded-4 shadow'
            }}
        }});";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "sweetalert", script, true);
        }
        protected void Page_Init(object sender, EventArgs e)
        {
            if (Request.Form["__EVENTTARGET"] == "MarkAsRead")
            {
                int msgId = Convert.ToInt32(Request.Form["__EVENTARGUMENT"]);
                MarkMessageRead(msgId);
            }
        }
        private void GetUnreadCount()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Waxaan soo tirineynaa fariimaha Academy ka yimid ee IsRead-koodu yahay 0
                string sql = "SELECT COUNT(*) FROM Messages WHERE SenderType = 'Academy' AND IsRead = 0";
                SqlCommand cmd = new SqlCommand(sql, conn);
                conn.Open();
                int count = (int)cmd.ExecuteScalar();

                if (count > 0)
                {
                    litUnreadCount.Text = $@"<span class='position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger' 
                                    style='margin-left:-20px; margin-top:10px;'>{count}</span>";
                }
                else { litUnreadCount.Text = ""; }
            }
        }
        private void MarkMessageRead(int msgId)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "UPDATE Messages SET IsRead = 1 WHERE MessageID = @id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@id", msgId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
            GetUnreadCount(); // Dib u cusubbee tirada markii mid la akhriyo
        }

        private void UpdateNotificationBadge()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Waxaan soo tirineynaa fariimaha Sender-koodu yahay Academy ee IsRead-koodu yahay 0
                string sql = "SELECT COUNT(*) FROM Messages WHERE SenderType = 'Academy' AND IsRead = 0";
                SqlCommand cmd = new SqlCommand(sql, conn);
                conn.Open();
                int unreadCount = (int)cmd.ExecuteScalar();

                if (unreadCount > 0)
                {
                    // Waxaan soo bandhigeynaa tirada fariimaha cusub (Gaduud)
                    litUnreadCount.Text = $"<span class='badge bg-danger ms-2'>{unreadCount}</span>";
                }
                else
                {
                    // Haddii IsRead ay wada yihiin 1, meeshu waa faaruq
                    litUnreadCount.Text = "";
                }
            }
        }

        private void MarkAsRead(int msgId)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Markii la furo fariinta, IsRead-ka waxaa laga dhigayaa 1 (Loo akhriyey)
                string sql = "UPDATE Messages SET IsRead = 1 WHERE MessageID = @id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@id", msgId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
            // Kadib markii la akhriyo, dib u cusubbee tirada kore (Badge-ka)
            UpdateNotificationBadge();
        }
        private void LoadAdminInbox()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                // Waxaan soo akhrineynaa dhamaan fariimaha, iyadoo IsRead ay ku jirto
                string q = @"SELECT M.*, A.AcademyName as SenderName 
                   FROM Messages M 
                   LEFT JOIN Academies A ON M.SenderID = A.AcademyID 
                   WHERE SenderType = 'Academy' 
                   ORDER BY IsRead ASC, SentDate DESC"; // IsRead ASC waxay keenaysaa kuwa cusub kor

                SqlDataAdapter sda = new SqlDataAdapter(q, con);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                rptAdminInbox.DataSource = dt;
                rptAdminInbox.DataBind();
            }
        }
        private void UpdateDashboardCounter()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Kaliya tiri inta Status-koodu yahay 'Pending'
                SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM AcademyRequests WHERE Status = 'Pending'", conn);
                conn.Open();
                int count = (int)cmd.ExecuteScalar();

                if (count > 0)
                {
                    // Waxay u muuqanaysaa sidii WhatsApp Notification Badge (1, 2, 3...)
                    litUnreadCount.Text = $"<span class='badge rounded-pill bg-danger ms-2'>{count}</span>";
                }
                else
                {
                    litUnreadCount.Text = ""; // Haddii ay 0 tahay, badge-ku wuu tirtirmayaa
                }
            }
        }
        private void GetPendingCount()
        {
            string connStr = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Kaliya tiri inta Status-koodu yahay 'Pending'
                SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM AcademyRequests WHERE Status = 'Pending'", conn);
                conn.Open();
                int count = (int)cmd.ExecuteScalar();

                if (count > 0)
                {
                    // Waxay u muuqanaysaa sidii WhatsApp-ka oo kale (Badge Cas)
                    Literal1.Text = $"<span class='position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger' style='font-size: 0.7rem;'>{count}</span>";
                }
            }
        }
    }
}