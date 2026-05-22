using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FootballAcademy
{
    public partial class ManagePlayers : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AcademyID"] == null) { Response.Redirect("Login.aspx"); return; }
            if (!IsPostBack) { LoadData(); }
        }

        private void LoadData(string query = "")
        {
            if (Session["AcademyID"] == null) return;

            if (string.IsNullOrEmpty(query))
                query = "SELECT PlayerID, FullName, Position, Phone, Email, ShirtNumber, ContractEndDate FROM Players WHERE AcademyID=" + Session["AcademyID"];

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlDataAdapter sda = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                gvPlayers.DataSource = dt;
                gvPlayers.DataBind();
            }
        }

        protected void gv_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteRow")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                DeletePlayerFinal(id);
            }
            else if (e.CommandName == "EditRow")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                hfID.Value = id.ToString();
                LoadPlayer(id);
                pnlEdit.Visible = true;
            }
        }

        private void DeletePlayerFinal(int id)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                SqlTransaction trans = conn.BeginTransaction();
                try
                {
                    string deleteQuery = @"
                        DELETE FROM EmailLogs WHERE PlayerID = @id;
                        DELETE FROM Attendance WHERE PlayerID = @id;
                        DELETE FROM MatchStats WHERE PlayerID = @id;
                        DELETE FROM Injuries WHERE PlayerID = @id;
                        DELETE FROM Players WHERE PlayerID = @id;";

                    SqlCommand cmd = new SqlCommand(deleteQuery, conn, trans);
                    cmd.Parameters.AddWithValue("@id", id);
                    cmd.ExecuteNonQuery();
                    trans.Commit();

                    LoadData();
                    // Alert-ka Tirtirista (Qurxin)
                    ShowSweetAlert("Guul!", "Ciyaaryahanka si guul leh ayaa loo tirtiray!", "success");
                }
                catch (Exception ex)
                {
                    trans.Rollback();
                    string errorMessage = ex.Message.Replace("'", "").Replace("\r", "").Replace("\n", "");
                    // Alert-ka Error-ka (Qurxin)
                    ShowSweetAlert("Khalad!", "Error: " + errorMessage, "error");
                }
            }
        }

        private void LoadPlayer(int id)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT FullName, Position, Phone, Email, ShirtNumber, ContractEndDate FROM Players WHERE PlayerID=@id", conn);
                cmd.Parameters.AddWithValue("@id", id);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtName.Text = dr["FullName"].ToString();
                    txtPos.Text = dr["Position"].ToString();
                    txtPhone.Text = dr["Phone"].ToString();
                    txtEmail.Text = dr["Email"].ToString();
                    txtShirtNumber.Text = dr["ShirtNumber"].ToString();
                    if (dr["ContractEndDate"] != DBNull.Value)
                    {
                        txtEndDate.Text = Convert.ToDateTime(dr["ContractEndDate"]).ToString("yyyy-MM-dd");
                    }
                }
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("UPDATE Players SET FullName=@n, Position=@p, Phone=@ph, Email=@e, ShirtNumber=@sn, ContractEndDate=@ced WHERE PlayerID=@id", conn);
                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@p", txtPos.Text);
                cmd.Parameters.AddWithValue("@ph", txtPhone.Text);
                cmd.Parameters.AddWithValue("@e", txtEmail.Text);
                cmd.Parameters.AddWithValue("@sn", txtShirtNumber.Text);
                cmd.Parameters.AddWithValue("@id", hfID.Value);
                cmd.Parameters.AddWithValue("@ced", txtEndDate.Text);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
            pnlEdit.Visible = false;
            LoadData();
            // Alert-ka Update-ka (Qurxin)
            ShowSweetAlert("Guul!", "Xogta ciyaaryahanka si guul leh ayaa loo cusboonaysiiyay!", "success");
        }

        protected void btnCancel_Click(object sender, EventArgs e) { pnlEdit.Visible = false; }

        protected void txtSearchPhone_TextChanged(object sender, EventArgs e)
        {
            string searchText = txtSearchPhone.Text.Trim();
            string query = "SELECT PlayerID, FullName, Position, Phone, Email, ShirtNumber, ContractEndDate FROM Players WHERE AcademyID=" + Session["AcademyID"];

            if (!string.IsNullOrEmpty(searchText))
            {
                query += $" AND (Phone LIKE '%{searchText}%' OR ShirtNumber LIKE '%{searchText}%')";
            }

            LoadData(query);
        }

        // Method-ka qurxinta fariimaha (SweetAlert2)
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