using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Net;
using System.Net.Mail;

namespace FootballAcademy
{
    public partial class ForgetPassword : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void btnCheckEmail_Click(object sender, EventArgs e)
        {
            string email = txtRecoveryEmail.Text.Trim();

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT AcademyID, AcademyName FROM Academies WHERE AcademyEmail = @email";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@email", email);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    string academyID = dr["AcademyID"].ToString();
                    string academyName = dr["AcademyName"].ToString();

                    // Samee 6-Digit Code
                    Random rand = new Random();
                    string otp = rand.Next(100000, 999999).ToString();

                    // Kaydi xogta Session-ka
                    Session["ResetOTP"] = otp;
                    Session["ResetEmail"] = email;
                    Session["ResetID"] = academyID;

                    // U dir Email-ka (Function-ka hoose ayaa diraya)
                    if (SendBulkEmail(email, academyName, otp))
                    {
                        ShowAlert("Code Sent", "Code-ka 6-da digit ah waxaa loo diray email-kaaga.", "success");
                        mvForgetPass.ActiveViewIndex = 1;
                    }
                    else
                    {
                        ShowAlert("Error", "Email-ka waa la diri waayay. Fadlan iska hubi internet-ka ama SMTP config.", "error");
                    }
                }
                else
                {
                    ShowAlert("Error", "Email-kan lagama helin nidaamka!", "error");
                }
            }
        }

        private bool SendBulkEmail(string toEmail, string academyName, string otp)
        {
            try
            {
                // --- SMTP CONFIGURATION ---
                string fromEmail = "footballacademy4343@gmail.com"; // Geli Email-kaaga
                string appPassword = "qgpz zset wipg iehs";    // Geli App Password-kaaga

                MailMessage mail = new MailMessage();
                mail.From = new MailAddress(fromEmail, "Football Management System");
                mail.To.Add(toEmail);
                mail.Subject = "Password Reset Code";
                mail.IsBodyHtml = true;
                mail.Body = $@"
                    <div style='font-family: Arial; padding: 20px; border: 1px solid #eee;'>
                        <h2 style='color: #1E40AF;'>Verification Code</h2>
                        <p>Hello <b>{academyName}</b>,</p>
                        <p>Waxaad codsatay in lagaa caawiyo Password-ka. Fadlan isticmaal code-kan hoose:</p>
                        <div style='background: #f4f7f6; padding: 15px; text-align: center; font-size: 24px; font-weight: bold; letter-spacing: 5px; color: #1E40AF;'>
                            {otp}
                        </div>
                        <p style='margin-top: 20px;'>Code-kani wuxuu dhacayaa dhowaan.</p>
                    </div>";

                SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
                smtp.EnableSsl = true;
                smtp.UseDefaultCredentials = false;
                smtp.Credentials = new NetworkCredential(fromEmail, appPassword);

                smtp.Send(mail);
                return true;
            }
            catch (Exception ex)
            {
                // Log error if needed: ex.Message
                return false;
            }
        }

        protected void btnVerifyOTP_Click(object sender, EventArgs e)
        {
            if (txtOTP.Text == Session["ResetOTP"]?.ToString())
            {
                mvForgetPass.ActiveViewIndex = 2;
            }
            else
            {
                ShowAlert("Error", "Code-ka aad gelisay waa khalad!", "error");
            }
        }

        protected void btnUpdatePass_Click(object sender, EventArgs e)
        {
            if (txtNewPass.Text != txtConfirmPass.Text || string.IsNullOrEmpty(txtNewPass.Text))
            {
                ShowAlert("Error", "Password-yadu isma laha!", "error");
                return;
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "UPDATE Academies SET AcademyPassword = @pass WHERE AcademyID = @id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@pass", txtNewPass.Text);
                cmd.Parameters.AddWithValue("@id", Session["ResetID"]);
                conn.Open();
                cmd.ExecuteNonQuery();

                string script = "Swal.fire({ title: 'Guul!', text: 'Password-ka waa la bedelay.', icon: 'success' }).then(() => { window.location.href='Login.aspx'; });";
                ScriptManager.RegisterStartupScript(this, GetType(), "success", script, true);
            }
        }

        private void ShowAlert(string title, string msg, string icon)
        {
            string script = $"Swal.fire({{ title: '{title}', text: '{msg}', icon: '{icon}' }});";
            ScriptManager.RegisterStartupScript(this, GetType(), "alert", script, true);
        }
    }
}