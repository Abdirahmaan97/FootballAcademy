using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace FootballAcademy
{
    public partial class Support : System.Web.UI.Page
    {
        string connString = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Waxaan hubineynaa in qofku soo galay (Login), haddii kale u dir Login.aspx
            if (Session["AcademyID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadInbox();
            }
        }

        private void LoadInbox()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                // SQL query-gaaga
                string q = @"SELECT * FROM Messages 
                             WHERE (ReceiverID = @aid OR ReceiverID = 0) 
                             OR (SenderType = 'Academy' AND SenderID = @aid) 
                             ORDER BY SentDate DESC";

                SqlCommand cmd = new SqlCommand(q, con);

                // HALKAN AYAA LAGU SAXAY: Waxaan hubineynaa in Session-ku uusan null ahaanin
                object academyId = Session["AcademyID"] ?? DBNull.Value;
                cmd.Parameters.AddWithValue("@aid", academyId);

                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                try
                {
                    sda.Fill(dt);
                    rptMessages.DataSource = dt;
                    rptMessages.DataBind();
                }
                catch (Exception ex)
                {
                    // Haddii uu khalad dhaco log gareey ama soo saar
                    Response.Write("Error: " + ex.Message);
                }
            }
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            // Hubi in sanduuqyadu buuxaan
            if (string.IsNullOrEmpty(txtSub.Text) || string.IsNullOrEmpty(txtMsg.Text)) return;

            // Mar kale hubi Session-ka intaan fariinta la dirin
            if (Session["AcademyID"] == null) return;

            using (SqlConnection con = new SqlConnection(connString))
            {
                string q = "INSERT INTO Messages (SenderType, SenderID, ReceiverID, Subject, MessageBody) VALUES ('Academy', @aid, 1, @sub, @msg)";
                SqlCommand cmd = new SqlCommand(q, con);

                cmd.Parameters.AddWithValue("@aid", Session["AcademyID"]);
                cmd.Parameters.AddWithValue("@sub", txtSub.Text.Trim());
                cmd.Parameters.AddWithValue("@msg", txtMsg.Text.Trim());

                try
                {
                    con.Open();
                    cmd.ExecuteNonQuery();

                    string script = "Swal.fire('Sent!', 'Fariintaada waa la gudbiyey.', 'success').then(() => { window.location.href='Support.aspx'; });";
                    ScriptManager.RegisterStartupScript(this, GetType(), "msg", script, true);
                }
                catch (Exception ex)
                {
                    Response.Write("Error: " + ex.Message);
                }
            }
        }
    }
}