using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Net;
using System.Net.Mail;

namespace FootballAcademy
{
    public partial class AdminSecurity : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void btnCheckEmail_Click(object sender, EventArgs e)
        {
            string email = txtAdminEmail.Text.Trim();

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Waxaan ka raadinaynaa Table-kaaga dbo.Users halka uu Role-ku yahay SuperAdmin
                string sql = "SELECT UserID, Username FROM dbo.Users WHERE Email = @email AND Role = 'SuperAdmin'";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@email", email);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    string adminID = dr["UserID"].ToString();
                    string adminName = dr["Username"].ToString();

                    Random rand = new Random();
                    string otp = rand.Next(100000, 999999).ToString();

                    Session["AdminOTP"] = otp;
                    Session["AdminResetID"] = adminID;

                    if (SendBulkEmail(email, adminName, otp))
                    {
                        ShowAlert("Code Sent", "Code-ka xaqiijinta waxaa loo diray email-kaaga.", "success");
                        mvAdminSecurity.ActiveViewIndex = 1;
                    }
                    else
                    {
                        ShowAlert("Error", "Email-ka waa la diri waayay. Hubi internet-ka.", "error");
                    }
                }
                else
                {
                    ShowAlert("Error", "Email-kan lagama helin diiwaanka SuperAdmin-ka!", "error");
                }
            }
        }


        private bool SendBulkEmail(string toEmail, string adminName, string otp)
        {
            try
            {
                string fromEmail = "footballacademy4343@gmail.com";
                string appPassword = "qgpz zset wipg iehs";

                MailMessage mail = new MailMessage();
                mail.From = new MailAddress(fromEmail, "Football Admin Security");
                mail.To.Add(toEmail);
                mail.Subject = "Admin Access Reset Code";
                mail.IsBodyHtml = true;
                mail.Body = $@"
                    <div style='font-family: Arial; padding: 20px; border: 1px solid #eee;'>
                        <h2 style='color: #1E40AF;'>Admin Security Code</h2>
                        <p>Mudane <b>{adminName}</b>,</p>
                        <p>Waxaad codsatay in aad beddesho password-ka Admin-ka. Isticmaal code-kan:</p>
                        <div style='background: #f4f7f6; padding: 15px; text-align: center; font-size: 24px; font-weight: bold; color: #1E40AF;'>
                            {otp}
                        </div>
                    </div>";

                SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
                smtp.EnableSsl = true;
                smtp.UseDefaultCredentials = false;
                smtp.Credentials = new NetworkCredential(fromEmail, appPassword);
                smtp.Send(mail);
                return true;
            }
            catch { return false; }
        }

        protected void btnVerifyOTP_Click(object sender, EventArgs e)
        {
            if (txtOTP.Text == Session["AdminOTP"]?.ToString())
            {
                mvAdminSecurity.ActiveViewIndex = 2;
            }
            else
            {
                ShowAlert("Error", "Code-ka waa khalad!", "error");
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
                string sql = "UPDATE dbo.Users SET Password = @pass WHERE UserID = @id AND Role = 'SuperAdmin'";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@pass", txtNewPass.Text.Trim());
                cmd.Parameters.AddWithValue("@id", Session["AdminResetID"]);
                conn.Open();
                cmd.ExecuteNonQuery();

                string script = "Swal.fire({ title: 'Guul!', text: 'Admin Password waa la cusboonaysiiyay.', icon: 'success' }).then(() => { window.location.href='Login.aspx'; });";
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