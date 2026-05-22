using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace FootballAcademy
{
    public partial class Login : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string user = txtUser.Text.Trim();
            string pass = txtPass.Text.Trim();

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // SQL-kan wuxuu u shaqeynayaa sidan:
                // 1. Haddii AcademyPassword uu jiro (not null), midkaas kaliya ayuu ku ogolaanayaa.
                // 2. Haddii AcademyPassword uu wali madhan yahay (null), kii hore (u.Password) ayuu eegayaa.
                string sql = @"SELECT u.UserID, u.Role, u.AcademyID, a.IsActive 
                               FROM Users u 
                               LEFT JOIN Academies a ON u.AcademyID = a.AcademyID 
                               WHERE u.Username = @u 
                               AND (
                                   (a.AcademyPassword IS NOT NULL AND a.AcademyPassword <> '' AND a.AcademyPassword = @p)
                                   OR 
                                   ((a.AcademyPassword IS NULL OR a.AcademyPassword = '') AND u.Password = @p)
                               )";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@u", user);
                cmd.Parameters.AddWithValue("@p", pass);

                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    string role = dr["Role"].ToString();

                    if (role == "SuperAdmin")
                    {
                        Session["Role"] = "SuperAdmin";
                        Response.Redirect("SuperAdmin.aspx");
                    }
                    else
                    {
                        bool isActive = dr["IsActive"] != DBNull.Value && Convert.ToBoolean(dr["IsActive"]);

                        if (isActive)
                        {
                            Session["AcademyID"] = dr["AcademyID"];
                            Session["Role"] = role;
                            Response.Redirect("AcademyDashboard.aspx");
                        }
                        else
                        {
                            ShowSweetAlert("Laga joojiyey!", "Academy-gaaga waa laga joojiyey System-ka. Fadlan la xiriir Super Admin-ka.", "warning");
                        }
                    }
                }
                else
                {
                    ShowSweetAlert("Khalad!", "Username ama Password waa khalad!", "error");
                }
            }
        }

        private void ShowSweetAlert(string title, string msg, string icon)
        {
            string script = $@"
                Swal.fire({{
                    title: '{title}',
                    text: '{msg}',
                    icon: '{icon}',
                    confirmButtonColor: '#4361ee',
                    confirmButtonText: 'OK',
                    background: '#1e293b',
                    color: '#fff'
                }});";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "sweetalert", script, true);
        }
       
    }
}