using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI; // Waxaan ku daray si ScriptManager u shaqeeyo
using System.Web.UI.WebControls;

namespace FootballAcademy
{
    public partial class ManageStaff : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AcademyID"] == null) { Response.Redirect("Login.aspx"); return; }
            if (!IsPostBack) LoadData();
        }

        protected void txtSearchStaff_TextChanged(object sender, EventArgs e)
        {
            string phoneNum = txtSearchStaff.Text.Trim();
            string query = "SELECT StaffID, FullName, JobTitle, Phone, Email FROM Staff WHERE AcademyID=" + Session["AcademyID"];
            if (!string.IsNullOrEmpty(phoneNum)) query += $" AND Phone LIKE '%{phoneNum}%'";
            LoadData(query);
        }

        private void LoadData(string query = "")
        {
            if (Session["AcademyID"] == null) return;
            if (string.IsNullOrEmpty(query)) query = "SELECT StaffID, FullName, JobTitle, Phone, Email FROM Staff WHERE AcademyID=" + Session["AcademyID"];
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlDataAdapter sda = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                gvStaff.DataSource = dt;
                gvStaff.DataBind();
            }
        }

        protected void gv_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "EditRow")
            {
                hfID.Value = id.ToString();
                LoadStaff(id);
                pnlEdit.Visible = true;
            }
            else if (e.CommandName == "DeleteRow")
            {
                ExecuteSQL($"DELETE FROM Staff WHERE StaffID={id}");
                LoadData();
                // Alert-ka Tirtirista
                ShowSweetAlert("Guul!", "Shaqaalaha si guul leh ayaa loo tirtiray!", "success");
            }
        }

        private void LoadStaff(int id)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand($"SELECT FullName, JobTitle, Phone, Email FROM Staff WHERE StaffID={id}", conn);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtName.Text = dr["FullName"].ToString();
                    txtJob.Text = dr["JobTitle"].ToString();
                    txtPhone.Text = dr["Phone"].ToString();
                    txtEmail.Text = dr["Email"].ToString();
                }
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("UPDATE Staff SET FullName=@n, JobTitle=@j, Phone=@p, Email=@e WHERE StaffID=@id", conn);
                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@j", txtJob.Text);
                cmd.Parameters.AddWithValue("@p", txtPhone.Text);
                cmd.Parameters.AddWithValue("@e", txtEmail.Text);
                cmd.Parameters.AddWithValue("@id", hfID.Value);
                conn.Open(); cmd.ExecuteNonQuery();
            }
            pnlEdit.Visible = false;
            LoadData();
            // Alert-ka Cusboonaysiinta
            ShowSweetAlert("Guul!", "Xogta staff ka waa la cusboonaysiiyay!", "success");
        }

        private void ExecuteSQL(string sql)
        {
            using (SqlConnection conn = new SqlConnection(connStr)) { SqlCommand cmd = new SqlCommand(sql, conn); conn.Open(); cmd.ExecuteNonQuery(); }
        }

        // Method-ka loogu talagalay SweetAlert2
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