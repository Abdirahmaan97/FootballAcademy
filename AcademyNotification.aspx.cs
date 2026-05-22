using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Net;
using System.Net.Mail;
using System.Threading.Tasks;
using System.Web.UI; // Waxaan ku daray si ScriptManager u shaqeeyo
using System.Web.UI.WebControls;

namespace FootballAcademy
{
    public partial class AcademyNotification : System.Web.UI.Page
    {
        string connString = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;
        private const string AdminEmail = "footballacademy4343@gmail.com";
        private const string AdminPass = "qgpz zset wipg iehs";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "SuperAdmin")
            {
                Response.Redirect("Login.aspx");
            }
            else
            {
                if (!IsPostBack)
                {
                    LoadRegisteredAcademies();
                }
            }
        }

        private void LoadRegisteredAcademies()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                string query = "SELECT AcademyID, AcademyName + ' (' + AcademyEmail + ')' as DisplayInfo FROM Academies WHERE AcademyEmail IS NOT NULL ORDER BY AcademyName ASC";
                SqlCommand cmd = new SqlCommand(query, con);
                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    cblAcademies.DataSource = dt;
                    cblAcademies.DataTextField = "DisplayInfo";
                    cblAcademies.DataValueField = "AcademyID";
                    cblAcademies.DataBind();
                }
                else { litNoData.Visible = true; }
            }
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            string subject = txtSubject.Text.Trim();
            string body = txtBody.Text.Trim();

            if (string.IsNullOrEmpty(subject) || string.IsNullOrEmpty(body))
            {
                ShowAlert("Fadlan buuxi dhamaan meelaha banaan.", "warning");
                return;
            }

            DataTable dtRecipients = new DataTable();
            dtRecipients.Columns.Add("Email", typeof(string));
            dtRecipients.Columns.Add("Name", typeof(string));

            using (SqlConnection con = new SqlConnection(connString))
            {
                con.Open();
                foreach (ListItem item in cblAcademies.Items)
                {
                    if (item.Selected)
                    {
                        SqlCommand cmd = new SqlCommand("SELECT AcademyName, AcademyEmail FROM Academies WHERE AcademyID = @id", con);
                        cmd.Parameters.AddWithValue("@id", item.Value);
                        using (SqlDataReader dr = cmd.ExecuteReader())
                        {
                            if (dr.Read())
                            {
                                dtRecipients.Rows.Add(dr["AcademyEmail"].ToString(), dr["AcademyName"].ToString());
                            }
                        }
                    }
                }
            }

            if (dtRecipients.Rows.Count == 0)
            {
                ShowAlert("Fadlan dooro ugu yaraan hal Academy.", "warning");
                return;
            }

            // Background sending
            Task.Run(() => SendBulkAcademyEmails(dtRecipients, subject, body));

            ShowAlert($"Fariinta waa la bilaabay! Waxaa loo dirayaa {dtRecipients.Rows.Count} Academy.", "success");
            ResetForm();
        }

        private async Task SendBulkAcademyEmails(DataTable dt, string sub, string msg)
        {
            using (var smtp = new SmtpClient("smtp.gmail.com"))
            {
                smtp.Port = 587;
                smtp.Credentials = new NetworkCredential(AdminEmail, AdminPass);
                smtp.EnableSsl = true;

                foreach (DataRow row in dt.Rows)
                {
                    try
                    {
                        using (var mail = new MailMessage())
                        {
                            mail.From = new MailAddress(AdminEmail, "Super Admin | Academy Pro");
                            mail.Subject = sub;
                            mail.Body = $"Salaan sare {row["Name"]},\n\n{msg}\n\nMahadsanid,\nSuper Admin Office";
                            mail.To.Add(row["Email"].ToString());
                            await smtp.SendMailAsync(mail);
                        }
                    }
                    catch { /* Log error if needed */ }
                }
            }
        }

        private void ResetForm()
        {
            txtSubject.Text = ""; txtBody.Text = "";
            foreach (ListItem item in cblAcademies.Items) item.Selected = false;
        }

        // --- QAYBTA ALERT-KA EE LA QURXIYAY ---
        private void ShowAlert(string msg, string type = "info")
        {
            string title = type == "success" ? "Guul!" : (type == "warning" ? "Digniin!" : "Fariin");
            string script = $@"
                Swal.fire({{
                    title: '{title}',
                    text: '{msg}',
                    icon: '{type}',
                    confirmButtonColor: '#4361ee',
                    confirmButtonText: 'OK'
                }});";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "sweetalert", script, true);
        }
    }
}