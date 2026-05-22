using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace FootballAcademy
{
    public partial class Players : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AcademyID"] == null) Response.Redirect("Login.aspx");

            if (!IsPostBack)
            {
                txtStartDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (Session["AcademyID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            // 2. Hubinta End Date (Qurxin Alert)
            if (string.IsNullOrEmpty(txtEndDate.Text))
            {
                ShowSweetAlert("Digniin!", "Fadlan dooro taariikhda uu heshiisku ku egyahay.", "warning");
                return;
            }

            // 3. Hubinta Shirt Number (Qurxin Alert)
            if (string.IsNullOrEmpty(txtShirtNumber.Text))
            {
                ShowSweetAlert("Digniin!", "Fadlan geli Shirt Number-ka ciyaaryahanka.", "warning");
                return;
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                string checkQuery = "SELECT COUNT(*) FROM Players WHERE ShirtNumber = @sn AND AcademyID = @aid";
                SqlCommand checkCmd = new SqlCommand(checkQuery, conn);
                checkCmd.Parameters.AddWithValue("@sn", txtShirtNumber.Text.Trim());
                checkCmd.Parameters.AddWithValue("@aid", Session["AcademyID"]);

                int count = (int)checkCmd.ExecuteScalar();

                if (count > 0)
                {
                    ShowSweetAlert("Khalad!", "Shirt Number-kan horay ayaa loo qaatay! Fadlan dooro nambar kale.", "error");
                    return;
                }

                string insertQuery = @"INSERT INTO Players (FullName, Position, Phone, Email, AcademyID, ShirtNumber, ContractStartDate, ContractEndDate) 
                             VALUES (@n, @p, @ph, @em, @aid, @sn, @csd, @ced)";

                using (SqlCommand cmd = new SqlCommand(insertQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@n", txtName.Text.Trim());
                    cmd.Parameters.AddWithValue("@p", txtPos.Text.Trim());
                    cmd.Parameters.AddWithValue("@ph", txtPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@em", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@aid", Session["AcademyID"]);
                    cmd.Parameters.AddWithValue("@sn", txtShirtNumber.Text.Trim());
                    cmd.Parameters.AddWithValue("@csd", string.IsNullOrEmpty(txtStartDate.Text) ? DateTime.Now : Convert.ToDateTime(txtStartDate.Text));
                    cmd.Parameters.AddWithValue("@ced", Convert.ToDateTime(txtEndDate.Text));

                    cmd.ExecuteNonQuery();
                }
            }

            // 6. Guul iyo u wareejin (Qurxin Alert)
            ShowSweetAlert("Guul!", "Ciyaaryahanka iyo heshiiskiisa si guul leh ayaa loo keydiyay!", "success", "ManagePlayers.aspx");
        }

        // Method-ka cusub ee Alert-ka SweetAlert2
        private void ShowSweetAlert(string title, string msg, string type, string redirectUrl = "")
        {
            string script = $@"
                Swal.fire({{
                    title: '{title}',
                    text: '{msg}',
                    icon: '{type}',
                    confirmButtonColor: '#4361ee',
                    confirmButtonText: 'OK'
                }}){(!string.IsNullOrEmpty(redirectUrl) ? $".then((result) => {{ if (result.isConfirmed) {{ window.location.href = '{redirectUrl}'; }} }})" : "")};";

            ScriptManager.RegisterStartupScript(this, this.GetType(), "sweetalert", script, true);
        }
    }
}