using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;
using System.Web.UI;

namespace FootballAcademy
{
    public partial class Attendance : System.Web.UI.Page
    {
        string connString = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AcademyID"] == null) Response.Redirect("Login.aspx");

            if (!IsPostBack)
            {
                // Automatic Defaults: Door bisha iyo sanadka maanta lagu jiro
                ddlMonth.SelectedValue = DateTime.Now.Month.ToString();
                ddlYear.SelectedValue = DateTime.Now.Year.ToString();

                LoadPlayersToMark();
                LoadAttendanceReport();
            }
        }

        protected void SwitchType_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            string type = btn.CommandArgument;
            hfCurrentType.Value = type;
            litCurrentType.Text = type;
            litReportHeading.Text = type;

            // Update Panel Visibility
            pnlTraining.Visible = (type == "Training");
            pnlMatch.Visible = (type == "Match");

            // Update Tab Styling
            lnkTabTraining.CssClass = (type == "Training") ? "nav-link active" : "nav-link";
            lnkTabMatch.CssClass = (type == "Match") ? "nav-link active" : "nav-link";

            LoadAttendanceReport();
        }

        protected void FilterChanged(object sender, EventArgs e)
        {
            LoadAttendanceReport();
        }

        private void LoadPlayersToMark()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                // SHURUUDDII HORE: Ka saar qof kasta oo 'Injured' ah
                string query = @"SELECT PlayerID, FullName FROM Players 
                                WHERE AcademyID = @aid 
                                AND PlayerID NOT IN (SELECT PlayerID FROM Injuries WHERE Status = 'Injured')";

                SqlDataAdapter sda = new SqlDataAdapter(query, con);
                sda.SelectCommand.Parameters.AddWithValue("@aid", Session["AcademyID"]);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                gvTakeAttendance.DataSource = dt;
                gvTakeAttendance.DataBind();
            }
        }

        protected void btnSaveAttendance_Click(object sender, EventArgs e)
        {
            string type = hfCurrentType.Value;
            using (SqlConnection con = new SqlConnection(connString))
            {
                con.Open();
                foreach (GridViewRow row in gvTakeAttendance.Rows)
                {
                    int playerId = Convert.ToInt32(((HiddenField)row.FindControl("hfPlayerID")).Value);
                    string status = ((RadioButtonList)row.FindControl("rblStatus")).SelectedValue;

                    string query = "INSERT INTO Attendance (PlayerID, AttendanceDate, Status, AttendanceType) VALUES (@pid, GETDATE(), @status, @type)";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@pid", playerId);
                        cmd.Parameters.AddWithValue("@status", status);
                        cmd.Parameters.AddWithValue("@type", type);
                        cmd.ExecuteNonQuery();
                    }
                }
            }

            // --- ALERT-KA LA QURXIYAY (SWEETALERT2) ---
            ShowSweetAlert("Guul!", $"{type} records saved successfully!", "success");

            LoadAttendanceReport();
        }

        protected void btnExcel_Click(object sender, EventArgs e)
        {
            Response.Clear();
            Response.Buffer = true;
            string fileName = "Attendance_" + hfCurrentType.Value + "_" + ddlMonth.SelectedItem.Text + ".xls";
            Response.AddHeader("content-disposition", "attachment;filename=" + fileName);
            Response.Charset = "";
            Response.ContentType = "application/vnd.ms-excel";

            using (System.IO.StringWriter sw = new System.IO.StringWriter())
            {
                HtmlTextWriter hw = new HtmlTextWriter(sw);

                // Dooro Grid-ka la daabacayo hadba kii furan
                if (hfCurrentType.Value == "Training")
                    gvTrainingReport.RenderControl(hw);
                else
                    gvMatchReport.RenderControl(hw);

                Response.Output.Write(sw.ToString());
                Response.Flush();
                Response.End();
            }
        }

        public override void VerifyRenderingInServerForm(Control control)
        {
            /* Confirms that an HtmlForm control is rendered for the specified ASP.NET server control at run time. */
        }

        private void LoadAttendanceReport()
        {
            int month = int.Parse(ddlMonth.SelectedValue);
            int year = int.Parse(ddlYear.SelectedValue);
            int week = int.Parse(ddlWeek.SelectedValue);

            using (SqlConnection con = new SqlConnection(connString))
            {
                string query = @"SELECT A.AttendanceDate, P.FullName, A.Status 
                                FROM Attendance A 
                                INNER JOIN Players P ON A.PlayerID = P.PlayerID 
                                WHERE P.AcademyID = @aid 
                                AND A.AttendanceType = @type
                                AND MONTH(A.AttendanceDate) = @month 
                                AND YEAR(A.AttendanceDate) = @year";

                if (week > 0)
                {
                    if (week == 1) query += " AND DAY(A.AttendanceDate) BETWEEN 1 AND 7";
                    else if (week == 2) query += " AND DAY(A.AttendanceDate) BETWEEN 8 AND 14";
                    else if (week == 3) query += " AND DAY(A.AttendanceDate) BETWEEN 15 AND 21";
                    else if (week == 4) query += " AND DAY(A.AttendanceDate) >= 22";
                }

                query += " ORDER BY A.AttendanceDate DESC";

                SqlDataAdapter sda = new SqlDataAdapter(query, con);
                sda.SelectCommand.Parameters.AddWithValue("@aid", Session["AcademyID"]);
                sda.SelectCommand.Parameters.AddWithValue("@type", hfCurrentType.Value);
                sda.SelectCommand.Parameters.AddWithValue("@month", month);
                sda.SelectCommand.Parameters.AddWithValue("@year", year);

                DataTable dt = new DataTable();
                sda.Fill(dt);

                if (hfCurrentType.Value == "Training")
                {
                    gvTrainingReport.DataSource = dt;
                    gvTrainingReport.DataBind();
                }
                else
                {
                    gvMatchReport.DataSource = dt;
                    gvMatchReport.DataBind();
                }
            }
        }

        protected void btnBackHome_Click(object sender, EventArgs e) => Response.Redirect("AcademyDashboard.aspx");

        // --- METHOD CUSUB OO ALERT-KA QURXINAYA ---
        private void ShowSweetAlert(string title, string msg, string icon)
        {
            string script = $@"
                Swal.fire({{
                    title: '{title}',
                    text: '{msg}',
                    icon: '{icon}',
                    confirmButtonColor: '#28a745',
                    confirmButtonText: 'OK'
                }});";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "sweetalert", script, true);
        }
    }
}