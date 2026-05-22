using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Net;
using System.Net.Mail;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Threading.Tasks; // Waxaan ku daray qaybtan si emailku u noqdo mid fudud

namespace FootballAcademy
{
    public partial class PendingRequests : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) { LoadData(); }
        }

        private void LoadData()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM AcademyRequests WHERE Status = 'Pending' ORDER BY RequestID DESC";
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvRequests.DataSource = dt;
                gvRequests.DataBind();
            }
        }

        protected void btnApprove_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            int requestId = Convert.ToInt32(btn.CommandArgument);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                SqlTransaction trans = conn.BeginTransaction();
                try
                {
                    SqlCommand cmdGet = new SqlCommand("SELECT * FROM AcademyRequests WHERE RequestID = @id", conn, trans);
                    cmdGet.Parameters.AddWithValue("@id", requestId);
                    SqlDataReader dr = cmdGet.ExecuteReader();

                    if (dr.Read())
                    {
                        string email = dr["Email"].ToString();
                        string name = dr["AcademyName"].ToString();
                        dr.Close();

                        // 1. Update Status to 'Approved'
                        SqlCommand cmdUpd = new SqlCommand("UPDATE AcademyRequests SET Status = 'Approved' WHERE RequestID = @id", conn, trans);
                        cmdUpd.Parameters.AddWithValue("@id", requestId);
                        cmdUpd.ExecuteNonQuery();

                        // 2. Email Notification (Waa la fududeeyay - Background Task)
                        // Tani waxay oggolaanaysaa in boggu degdeg u refresh gareeyo isagoon sugin emailka
                        Task.Run(() => SendSuccessEmailBulk(email, name));

                        trans.Commit();
                        ScriptManager.RegisterStartupScript(this, GetType(), "swal", "Swal.fire('Guul', 'Codsiga waa la aqbalay, Email-kuna background-ka ayuu ka baxayaa!', 'success');", true);
                    }
                }
                catch (Exception ex)
                {
                    if (trans != null) trans.Rollback();
                    ScriptManager.RegisterStartupScript(this, GetType(), "swal", $"Swal.fire('Khalad', '{ex.Message}', 'error');", true);
                }
                finally { conn.Close(); LoadData(); }
            }
        }

        // Habka Bulk Email-ka ee fudud (Asynchronous)
        private void SendSuccessEmailBulk(string toEmail, string academyName)
        {
            try
            {
                string senderEmail = "footballacademy4343@gmail.com";
                string appPassword = "qgpz zset wipg iehs";

                using (MailMessage mail = new MailMessage())
                {
                    mail.From = new MailAddress(senderEmail, "Football Academy");
                    mail.To.Add(toEmail);
                    mail.Subject = "Codsigaagii Academy-ga waa la Aqbalay!";
                    mail.Body = $"Hambalyo {academyName}, \n\nCodsigaagii waa la ansixiyay. Waxaad hadda isticmaali kartaa nidaamka. \n\nMahadsanid.";
                    mail.IsBodyHtml = false;

                    using (SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587))
                    {
                        smtp.Credentials = new NetworkCredential(senderEmail, appPassword);
                        smtp.EnableSsl = true;
                        smtp.DeliveryMethod = SmtpDeliveryMethod.Network;
                        smtp.Send(mail);
                    }
                }
            }
            catch (Exception)
            {
                // Log error haddii loo baahdo, laakiin halkan ma joojinayo shaqada admin-ka
            }
        }
    }
}