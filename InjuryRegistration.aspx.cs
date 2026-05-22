using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace FootballAcademy
{
    public partial class InjuryRegistration : System.Web.UI.Page
    {
        // 1. Hubi in halkan ay ku qoran tahay 'connString' (labo n)
        string connString = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AcademyID"] == null)
            {
                Response.Redirect("Login.aspx");
            }
        }

        protected void btnSearchInjury_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connString)) // Waa sax hadda
            {
                string query = "SELECT PlayerID, FullName FROM Players WHERE Phone = @phone AND AcademyID = @aid";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@phone", txtPhoneSearch.Text.Trim());
                cmd.Parameters.AddWithValue("@aid", Session["AcademyID"]);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    pnlInjuryDetails.Visible = true;
                    litPlayerName.Text = dr["FullName"].ToString();
                    hfPlayerID.Value = dr["PlayerID"].ToString();
                }
                else
                {
                    ShowAlert("Ciyaaryahanka lama helin!", "error");
                    pnlInjuryDetails.Visible = false;
                }
            }
        }

        protected void btnSaveInjury_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                string query = "INSERT INTO Injuries (PlayerID, InjuryType, Status, DateReported) VALUES (@pid, @type, 'Injured', GETDATE())";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@pid", hfPlayerID.Value);
                cmd.Parameters.AddWithValue("@type", txtInjuryDesc.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();
                ShowAlert("Dhaawaca si guul leh ayaa loo diwaangeliyay!", "success");
                ResetFields();
            }
        }

        protected void btnSearchRecover_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                string query = @"SELECT i.InjuryID, p.FullName, i.InjuryType 
                                 FROM Injuries i JOIN Players p ON i.PlayerID = p.PlayerID 
                                 WHERE p.Phone = @phone AND i.Status = 'Injured' AND p.AcademyID = @aid";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@phone", txtPhoneRecover.Text.Trim());
                cmd.Parameters.AddWithValue("@aid", Session["AcademyID"]);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    pnlRecoverDetails.Visible = true;
                    litRecoverName.Text = dr["FullName"].ToString();
                    litCurrentInjury.Text = dr["InjuryType"].ToString();
                    hfInjID.Value = dr["InjuryID"].ToString();
                }
                else
                {
                    ShowAlert("Ma jiro dhaawac u diwaangashan!", "warning");
                    pnlRecoverDetails.Visible = false;
                }
            }
        }

        protected void btnMarkRecovered_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                string query = "UPDATE Injuries SET Status = 'Recovered' WHERE InjuryID = @id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", hfInjID.Value);
                con.Open();
                cmd.ExecuteNonQuery();
                ShowAlert("Ciyaaryahanka waa uu bogsaday!", "success");
                ResetFields();
            }
        }

        // Method-ka ShowAlert oo la casriyeeyay (SweetAlert2)
        private void ShowAlert(string msg, string type = "success")
        {
            string title = type == "success" ? "Guul!" : (type == "error" ? "Khalad!" : "Digniin!");

            // ScriptManager ayaa loo isticmaalay si uu ula shaqeeyo UpdatePanels haddii ay jiraan
            string script = $@"
                Swal.fire({{
                    title: '{title}',
                    text: '{msg}',
                    icon: '{type}',
                    confirmButtonColor: '#4361ee',
                    confirmButtonText: 'OK'
                }});";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "sweetalert", script, true);
        }

        private void ResetFields()
        {
            txtPhoneSearch.Text = txtPhoneRecover.Text = txtInjuryDesc.Text = "";
            pnlInjuryDetails.Visible = pnlRecoverDetails.Visible = false;
        }
    }
}