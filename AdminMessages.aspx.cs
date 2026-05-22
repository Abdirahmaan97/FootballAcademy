using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;
using System.Web.UI;

namespace FootballAcademy
{
    public partial class AdminMessages : System.Web.UI.Page
    {
        string connString = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack && Request.Form["__EVENTTARGET"] == "MarkAsRead")
            {
                string arg = Request.Form["__EVENTARGUMENT"];
                if (!string.IsNullOrEmpty(arg))
                {
                    UpdateMessageStatus(Convert.ToInt32(arg));
                }
            }

            if (!IsPostBack)
            {
                LoadAcademies();
                LoadAdminInbox();
            }
        }

        private void UpdateMessageStatus(int msgId)
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                string query = "UPDATE Messages SET IsRead = 1 WHERE MessageID = @id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", msgId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
            LoadAdminInbox();
        }

        protected void btnMarkAll_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                string query = "UPDATE Messages SET IsRead = 1 WHERE IsRead = 0 AND SenderType = 'Academy'";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();
                cmd.ExecuteNonQuery();
            }
            LoadAdminInbox();
        }

        private void LoadAdminInbox()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                string q = @"SELECT M.*, A.AcademyName as SenderName 
                           FROM Messages M 
                           LEFT JOIN Academies A ON M.SenderID = A.AcademyID 
                           WHERE SenderType = 'Academy' 
                           ORDER BY IsRead ASC, SentDate DESC";

                SqlDataAdapter sda = new SqlDataAdapter(q, con);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                rptAdminInbox.DataSource = dt;
                rptAdminInbox.DataBind();

                int unread = GetUnreadCount();
                if (unread > 0)
                {
                    lblBadgeTirada.Text = unread.ToString();
                    lblBadgeTirada.Visible = true;
                    litCountBox.Text = $"<span class='badge bg-danger'>{unread} New Messages</span>";
                }
                else
                {
                    lblBadgeTirada.Visible = false;
                    litCountBox.Text = "<span class='badge bg-secondary text-white'>No New Messages</span>";
                }
            }
        }

        public int GetUnreadCount()
        {
            int count = 0;
            using (SqlConnection con = new SqlConnection(connString))
            {
                string query = "SELECT COUNT(*) FROM Messages WHERE IsRead = 0 AND SenderType = 'Academy'";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();
                count = (int)cmd.ExecuteScalar();
            }
            return count;
        }

        private void LoadAcademies()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand("SELECT AcademyID, AcademyName FROM Academies", con);
                con.Open();
                ddlAcademies.DataSource = cmd.ExecuteReader();
                ddlAcademies.DataTextField = "AcademyName";
                ddlAcademies.DataValueField = "AcademyID";
                ddlAcademies.DataBind();
                ddlAcademies.Items.Insert(0, new ListItem("All Academies (Broadcast)", "0"));
            }
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtSub.Text) || string.IsNullOrEmpty(txtMsg.Text)) return;

            using (SqlConnection con = new SqlConnection(connString))
            {
                string q = "INSERT INTO Messages (SenderType, SenderID, ReceiverID, Subject, MessageBody, IsRead) VALUES ('Admin', 1, @rid, @sub, @msg, 1)";
                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@rid", ddlAcademies.SelectedValue);
                cmd.Parameters.AddWithValue("@sub", txtSub.Text);
                cmd.Parameters.AddWithValue("@msg", txtMsg.Text);
                con.Open();
                cmd.ExecuteNonQuery();

                string script = "Swal.fire({title: 'Sent!', text: 'Waa la diray.', icon: 'success', background: '#1e293b', color: '#fff'}).then(() => { window.location.href='AdminMessages.aspx'; });";
                ScriptManager.RegisterStartupScript(this, GetType(), "msg", script, true);
            }
        }
    }
}