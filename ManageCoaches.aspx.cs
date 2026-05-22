using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI; // Waxaan ku daray midan si ScriptManager u shaqeeyo
using System.Web.UI.WebControls;

namespace FootballAcademy
{
    public partial class ManageCoaches : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AcademyID"] == null) { Response.Redirect("Login.aspx"); return; }
            if (!IsPostBack) LoadData();
        }

        protected void txtSearchCoach_TextChanged(object sender, EventArgs e)
        {
            string phoneNum = txtSearchCoach.Text.Trim();
            string query = "SELECT CoachID, FullName, Specialization, Phone, Email FROM Coaches WHERE AcademyID=" + Session["AcademyID"];
            if (!string.IsNullOrEmpty(phoneNum)) query += $" AND Phone LIKE '%{phoneNum}%'";
            LoadData(query);
        }

        private void LoadData(string query = "")
        {
            if (Session["AcademyID"] == null) return;
            if (string.IsNullOrEmpty(query)) query = "SELECT CoachID, FullName, Specialization, Phone, Email FROM Coaches WHERE AcademyID=" + Session["AcademyID"];
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlDataAdapter sda = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                gvCoaches.DataSource = dt;
                gvCoaches.DataBind();
            }
        }

        protected void gv_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "EditRow")
            {
                hfID.Value = id.ToString();
                LoadCoach(id);
                pnlEdit.Visible = true;
            }
            else if (e.CommandName == "DeleteRow")
            {
                ExecuteSQL($"DELETE FROM Coaches WHERE CoachID={id}");
                LoadData();
                // Alert-ka tirtirista
                ShowSweetAlert("Guul!", "Xogta macallinka si guul leh ayaa loo tirtiray!", "success");
            }
        }

        private void LoadCoach(int id)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand($"SELECT FullName, Specialization, Phone, Email FROM Coaches WHERE CoachID={id}", conn);
                conn.Open(); SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read()) { txtName.Text = dr["FullName"].ToString(); txtSpec.Text = dr["Specialization"].ToString(); txtPhone.Text = dr["Phone"].ToString(); txtEmail.Text = dr["Email"].ToString(); }
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("UPDATE Coaches SET FullName=@n, Specialization=@s, Phone=@p, Email=@e WHERE CoachID=@id", conn);
                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@s", txtSpec.Text);
                cmd.Parameters.AddWithValue("@p", txtPhone.Text);
                cmd.Parameters.AddWithValue("@e", txtEmail.Text);
                cmd.Parameters.AddWithValue("@id", hfID.Value);
                conn.Open(); cmd.ExecuteNonQuery();
            }
            pnlEdit.Visible = false;
            LoadData();
            // Alert-ka update-ka
            ShowSweetAlert("Guul!", "Xogta macallinka waa la cusboonaysiiyay!", "success");
        }

        private void ExecuteSQL(string sql) { using (SqlConnection conn = new SqlConnection(connStr)) { SqlCommand cmd = new SqlCommand(sql, conn); conn.Open(); cmd.ExecuteNonQuery(); } }

        // Method-ka cusub ee Alert-ka quruxda badan
        private void ShowSweetAlert(string title, string msg, string icon)
        {
            string script = $@"
                Swal.fire({{
                    title: '{title}',
                    text: '{msg}',
                    icon: '{icon}',
                    confirmButtonColor: '#4361ee',
                    confirmButtonText: 'OK'
                }});";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "sweetalert", script, true);
        }
    }
}