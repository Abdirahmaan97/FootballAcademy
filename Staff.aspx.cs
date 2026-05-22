using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace FootballAcademy
{
    public partial class Staff : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AcademyID"] == null) Response.Redirect("Login.aspx");
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (Session["AcademyID"] == null) { Response.Redirect("Login.aspx"); return; }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("INSERT INTO Staff (FullName, JobTitle, Phone, Email, AcademyID) VALUES (@n, @j, @ph, @em, @aid)", conn);
                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@j", txtTitle.Text);
                cmd.Parameters.AddWithValue("@ph", txtPhone.Text);
                cmd.Parameters.AddWithValue("@em", txtEmail.Text);
                cmd.Parameters.AddWithValue("@aid", Session["AcademyID"]);
                conn.Open();
                cmd.ExecuteNonQuery();
            }

            // Alert-ka oo la qurxiyay loona beddelay SweetAlert2
            ShowPremiumAlert("Staff Added!", "AcademyDashboard.aspx");
        }

        // Method-ka cusub ee Alert-ka quruxda badan leh
        private void ShowPremiumAlert(string msg, string redirectUrl)
        {
            string script = $@"
                Swal.fire({{
                    title: 'Guul!',
                    text: '{msg}',
                    icon: 'success',
                    confirmButtonColor: '#4361ee',
                    confirmButtonText: 'OK'
                }}).then((result) => {{
                    if (result.isConfirmed) {{
                        window.location.href = '{redirectUrl}';
                    }}
                }});";

            ClientScript.RegisterStartupScript(this.GetType(), "sweetalert", script, true);
        }
    }
}