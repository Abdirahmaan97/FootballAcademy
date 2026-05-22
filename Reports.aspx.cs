using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FootballAcademy
{
    public partial class Reports : System.Web.UI.Page
    {
        // Hubi in magaca xiriirka Web.config uu yahay "MyDbConn"
        string connString = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AcademyID"] == null) Response.Redirect("Login.aspx");
        }

        protected void btnPlayersReport_Click(object sender, EventArgs e)
        {
            litReportTitle.Text = "Academy Players Report - " + DateTime.Now.ToShortDateString();

            // Waxaan isticmaalay kaliya tiirarka sawirka ka muuqda
            string query = @"SELECT FullName as [Name], ShirtNumber as [No#], Email, Position, Phone, Status
                             FROM Players 
                             WHERE AcademyID = @aid 
                             ORDER BY ShirtNumber ASC";

            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@aid", Session["AcademyID"]);
                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);

                gvReports.DataSource = dt;
                gvReports.DataBind();

                ToggleButtons(true);
            }
        }

        protected void btnCoachesReport_Click(object sender, EventArgs e)
        {
            litReportTitle.Text = "Coaches Listing Report - " + DateTime.Now.ToShortDateString();
            string query = "SELECT FullName as [Name], Specialization, Phone as [Contact] FROM Coaches WHERE AcademyID = @aid";
            LoadReport(query);
            ToggleButtons(true);
        }

        protected void btnStaffReport_Click(object sender, EventArgs e)
        {
            litReportTitle.Text = "Academy Staff Report - " + DateTime.Now.ToShortDateString();
            string query = "SELECT FullName as [Name], JobTitle as [Role], Phone as [Contact] FROM Staff WHERE AcademyID = @aid";
            LoadReport(query);
            ToggleButtons(true);
        }

        private void ToggleButtons(bool show)
        {
            btnExportExcel.Visible = show;
            btnPrint.Visible = show;
        }

        private void LoadReport(string query)
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@aid", Session["AcademyID"]);
                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                gvReports.DataSource = dt;
                gvReports.DataBind();
            }
        }

        protected void btnExportExcel_Click(object sender, EventArgs e)
        {
            Response.Clear();
            Response.AddHeader("content-disposition", "attachment;filename=AcademyReport.xls");
            Response.ContentType = "application/vnd.ms-excel";
            using (StringWriter sw = new StringWriter())
            {
                HtmlTextWriter hw = new HtmlTextWriter(sw);
                gvReports.RenderControl(hw);
                Response.Write(sw.ToString());
                Response.End();
            }
        }

        public override void VerifyRenderingInServerForm(Control control) { }
    }
}