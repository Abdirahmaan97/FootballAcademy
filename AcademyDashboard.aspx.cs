using System;
using System.Web.UI;
using System.Data.SqlClient;
using System.Configuration;

namespace FootballAcademy
{
    public partial class AcademyDashboard : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        public int PlayerCount = 0;
        public int CoachCount = 0;
        public int StaffCount = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AcademyID"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadAcademyInfo();
                LoadStats();
            }
        }

        private void LoadAcademyInfo()
        {
            int aid = Convert.ToInt32(Session["AcademyID"]);
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT AcademyName, LogoPath FROM Academies WHERE AcademyID = @aid";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@aid", aid);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    litAcademyName.Text = dr["AcademyName"].ToString();
                    imgAcademyLogo.ImageUrl = dr["LogoPath"].ToString();
                }
            }
        }

        private void LoadStats()
        {
            int aid = Convert.ToInt32(Session["AcademyID"]);
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                PlayerCount = (int)new SqlCommand("SELECT COUNT(*) FROM Players WHERE AcademyID=" + aid, conn).ExecuteScalar();
                litPlayerCount.Text = PlayerCount.ToString();

                CoachCount = (int)new SqlCommand("SELECT COUNT(*) FROM Coaches WHERE AcademyID=" + aid, conn).ExecuteScalar();
                litCoachCount.Text = CoachCount.ToString();

                StaffCount = (int)new SqlCommand("SELECT COUNT(*) FROM Staff WHERE AcademyID=" + aid, conn).ExecuteScalar();
                litStaffCount.Text = StaffCount.ToString();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
        protected void btnAcademySupport_Click(object sender, EventArgs e)
        {
            Response.Redirect("Support.aspx");
        }
    }
}