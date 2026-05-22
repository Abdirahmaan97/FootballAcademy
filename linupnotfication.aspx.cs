using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Net;
using System.Net.Mail;
using System.Threading.Tasks;
using System.Web.UI; // Waxaan ku daray ScriptManager awgiis
using System.Web.UI.WebControls;

namespace FootballAcademy
{
    public partial class linupnotfication_aspx : System.Web.UI.Page
    {
        string connString = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;
        private const string SystemEmail = "footballacademy4343@gmail.com";
        private const string SystemPassword = "qgpz zset wipg iehs";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AcademyID"] == null) Response.Redirect("Login.aspx");
            if (!IsPostBack)
            {
                LoadAcademyDetails();
                LoadEligiblePlayers();
            }
        }

        private void LoadAcademyDetails()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand("SELECT AcademyName FROM Academies WHERE AcademyID = @aid", con);
                cmd.Parameters.AddWithValue("@aid", Session["AcademyID"]);
                con.Open();
                lblAcademyName.Text = cmd.ExecuteScalar()?.ToString();
            }
        }

        private void LoadEligiblePlayers()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                string query = @"
            SELECT PlayerID, FullName + ' (#' + CAST(ShirtNumber AS VARCHAR) + ')' as PlayerInfo 
            FROM Players 
            WHERE AcademyID = @aid 
            AND Email IS NOT NULL 
            AND PlayerID NOT IN (
                SELECT PlayerID FROM Injuries 
                WHERE Status = 'Injured'
            )
            ORDER BY ShirtNumber ASC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@aid", Session["AcademyID"]);

                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    cblPlayers.DataSource = dt;
                    cblPlayers.DataTextField = "PlayerInfo";
                    cblPlayers.DataValueField = "PlayerID";
                    cblPlayers.DataBind();
                    litNoPlayers.Visible = false;
                }
                else
                {
                    cblPlayers.Items.Clear();
                    litNoPlayers.Visible = true;
                }
            }
        }

        protected void btnSendSelected_Click(object sender, EventArgs e)
        {
            string subject = txtTitle.Text.Trim();
            string message = txtMessage.Text.Trim();
            string academyName = lblAcademyName.Text;

            if (string.IsNullOrEmpty(subject) || string.IsNullOrEmpty(message))
            {
                ShowAlert("Digniin!", "Fadlan buuxi Subject-ka iyo Message-ka.", "warning");
                return;
            }

            DataTable dtRecipients = new DataTable();
            dtRecipients.Columns.Add("PlayerID", typeof(int));
            dtRecipients.Columns.Add("FullName", typeof(string));
            dtRecipients.Columns.Add("Email", typeof(string));

            using (SqlConnection con = new SqlConnection(connString))
            {
                con.Open();
                foreach (ListItem item in cblPlayers.Items)
                {
                    if (item.Selected)
                    {
                        SqlCommand cmd = new SqlCommand("SELECT PlayerID, FullName, Email FROM Players WHERE PlayerID = @pid", con);
                        cmd.Parameters.AddWithValue("@pid", item.Value);
                        using (SqlDataReader dr = cmd.ExecuteReader())
                        {
                            if (dr.Read())
                            {
                                dtRecipients.Rows.Add(dr["PlayerID"], dr["FullName"], dr["Email"]);
                            }
                        }
                    }
                }
            }

            if (dtRecipients.Rows.Count == 0)
            {
                ShowAlert("Digniin!", "Fadlan ugu yaraan dooro hal ciyaaryahan.", "warning");
                return;
            }

            Task.Run(() => ProcessBulkEmails(dtRecipients, subject, message, academyName));

            ShowAlert("Waa lagu guulaystay!", $"{dtRecipients.Rows.Count} ciyaaryahan ayaa Email-ka loo diray.", "success");

            txtTitle.Text = ""; txtMessage.Text = "";
            foreach (ListItem item in cblPlayers.Items) item.Selected = false;
        }

        private async Task ProcessBulkEmails(DataTable dtPlayers, string subject, string bodyText, string academyName)
        {
            using (var smtpClient = new SmtpClient("smtp.gmail.com"))
            {
                smtpClient.Port = 587;
                smtpClient.Credentials = new NetworkCredential(SystemEmail, SystemPassword);
                smtpClient.EnableSsl = true;

                foreach (DataRow row in dtPlayers.Rows)
                {
                    string toEmail = row["Email"].ToString();
                    string playerName = row["FullName"].ToString();
                    int pid = Convert.ToInt32(row["PlayerID"]);

                    try
                    {
                        using (var mail = new MailMessage())
                        {
                            mail.From = new MailAddress(SystemEmail, academyName);
                            mail.Subject = subject;
                            mail.Body = $"Asc {playerName},\n\n{bodyText}\n\nMahadsanid,\n{academyName}";
                            mail.To.Add(toEmail);

                            await smtpClient.SendMailAsync(mail);
                            LogEmail(pid, toEmail, "Success", null);
                        }
                    }
                    catch (Exception ex)
                    {
                        LogEmail(pid, toEmail, "Failed", ex.Message);
                    }
                }
            }
        }

        private void LogEmail(int pid, string email, string status, string error)
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                string query = "INSERT INTO EmailLogs (PlayerID, RecipientEmail, Status, ErrorMessage, SentDate) VALUES (@pid, @email, @status, @error, GETDATE())";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@pid", pid);
                cmd.Parameters.AddWithValue("@email", email);
                cmd.Parameters.AddWithValue("@status", status);
                cmd.Parameters.AddWithValue("@error", (object)error ?? DBNull.Value);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        // METHOD-KA CUSUB EE ALERT-KA QURUXDA BADAN
        private void ShowAlert(string title, string msg, string icon = "success")
        {
            string script = $@"
                Swal.fire({{
                    title: '{title}',
                    text: '{msg}',
                    icon: '{icon}',
                    confirmButtonColor: '#4361ee',
                    confirmButtonText: 'OK'
                }});";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "sweetalert", script, true);
        }

        protected void btnBackHome_Click(object sender, EventArgs e) { Response.Redirect("AcademyDashboard.aspx"); }
    }
}