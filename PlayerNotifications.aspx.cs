using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Net;
using System.Net.Mail;
using System.Threading.Tasks;

namespace FootballAcademy
{
    public partial class PlayerNotifications : System.Web.UI.Page
    {
        string connString = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        private const string SystemEmail = "footballacademy4343@gmail.com";
        private const string SystemPassword = "qgpz zset wipg iehs";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AcademyID"] == null) Response.Redirect("Login.aspx");
            if (!IsPostBack) { LoadAcademies(); }
        }

        protected void btnBackHome_Click(object sender, EventArgs e)
        {
            Response.Redirect("AcademyDashboard.aspx");
        }

        protected void btnSendBulk_Click(object sender, EventArgs e)
        {
            int academyId = Convert.ToInt32(ddlAcademy.SelectedValue);
            string academyName = ddlAcademy.SelectedItem.Text;
            string subject = txtTitle.Text;
            string bodyText = txtMessage.Text;

            if (string.IsNullOrEmpty(subject) || string.IsNullOrEmpty(bodyText))
            {
                ShowAlert("Fadlan buuxi Subject-ka iyo Message-ka.");
                return;
            }

            DataTable dtPlayers = GetPlayers(academyId);

            Task.Run(() => ProcessBulkEmails(dtPlayers, subject, bodyText, academyName));

            ShowAlert("Waa la bilaabay dirista emails-ka!");
            txtTitle.Text = ""; txtMessage.Text = "";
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
                    string toEmail = row["Email"]?.ToString();
                    string playerName = row["FullName"]?.ToString();
                    int pid = Convert.ToInt32(row["PlayerID"]);

                    if (string.IsNullOrEmpty(toEmail)) continue;

                    try
                    {
                        using (var mail = new MailMessage())
                        {
                            mail.From = new MailAddress(SystemEmail, academyName);
                            mail.Subject = subject;
                            mail.Body = $"Asc {playerName},\n\n{bodyText}\n\nBest regards,\n{academyName} Management";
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

        private DataTable GetPlayers(int aid)
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlDataAdapter sda = new SqlDataAdapter("SELECT PlayerID, FullName, Email FROM Players WHERE AcademyID = @aid AND Email IS NOT NULL", con);
                sda.SelectCommand.Parameters.AddWithValue("@aid", aid);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                return dt;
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

        private void LoadAcademies()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlDataAdapter sda = new SqlDataAdapter("SELECT AcademyID, AcademyName FROM Academies", con);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                ddlAcademy.DataSource = dt;
                ddlAcademy.DataTextField = "AcademyName";
                ddlAcademy.DataValueField = "AcademyID";
                ddlAcademy.DataBind();
            }
        }

        private void ShowAlert(string msg)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", $"alert('{msg}');", true);
        }
    }
}