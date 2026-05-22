using System;
using System.IO;
using System.Web.UI;
using System.Configuration; // Waxaa loogu baahan yahay ConfigurationManager
using System.Data.SqlClient; // Waxaa loogu baahan yahay SQL Connection

namespace FootballAcademy
{
    public partial class RequestAcademy : System.Web.UI.Page
    {
        // Hubi in magaca 'MyDbConn' uu la mid yahay kan ku jira Web.config kaaga
        string connStr = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                // 1. Hubi in dhammaan xogta la buuxiyey
                if (string.IsNullOrEmpty(txtAcademyName.Text) || string.IsNullOrEmpty(txtEmail.Text) || string.IsNullOrEmpty(txtPhone.Text))
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "Swal.fire('Fadlan', 'Dhammaan meelaha banaan buuxi!', 'warning');", true);
                    return;
                }

                // 2. Maamul Sawirka (Logo Upload)
                string logoPath = "~/Logos/default.png"; // Sawirka default haddii aan mid kale la soo ruxin
                if (fuLogo.HasFile)
                {
                    string fileName = Path.GetFileName(fuLogo.FileName);
                    string extension = Path.GetExtension(fileName).ToLower();

                    // Hubi nooca sawirka
                    if (extension == ".jpg" || extension == ".png" || extension == ".jpeg")
                    {
                        string folderPath = Server.MapPath("~/Uploads/AcademyLogos/");

                        // Create folder if not exists
                        if (!Directory.Exists(folderPath))
                            Directory.CreateDirectory(folderPath);

                        // Magaca sawirka lagu keydinayo si uusan u noqon mid isku mid ah
                        string uniqueFileName = DateTime.Now.Ticks + "_" + fileName;
                        logoPath = "~/Uploads/AcademyLogos/" + uniqueFileName;
                        fuLogo.SaveAs(Server.MapPath(logoPath));
                    }
                    else
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "Swal.fire('Error', 'Sawirka kaliya JPG ama PNG u ogolow!', 'error');", true);
                        return;
                    }
                }

                // 3. DATABASE INSERT (Qaybtan ayaa kuu maqnayd)
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "INSERT INTO AcademyRequests (AcademyName, Email, Phone, LogoPath, Status, RequestDate) " +
                                 "VALUES (@Name, @Email, @Phone, @Logo, 'Pending', GETDATE())";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Name", txtAcademyName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                        cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                        cmd.Parameters.AddWithValue("@Logo", logoPath);

                        conn.Open();
                        cmd.ExecuteNonQuery();
                        conn.Close();
                    }
                }

                // 4. Farriin guul ah (SweetAlert)
                string successMsg = "Swal.fire({ title: 'Codsigaaga waa la diray!', text: 'Maamulka ayaa dib kala soo xiriiri doona.', icon: 'success', confirmButtonText: 'OK' }).then((result) => { window.location = 'Default.aspx'; });";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", successMsg, true);

                ClearForm();
            }
            catch (Exception ex)
            {
                // Waxaa muhiim ah inaan aragno error-ka haddii uu dhaco
                string errorMsg = ex.Message.Replace("'", "\\'"); // Si uusan u jabin JavaScript-ka
                ClientScript.RegisterStartupScript(this.GetType(), "alert", $"Swal.fire('Error', 'Wax baa khaldamay: {errorMsg}', 'error');", true);
            }
        }

        private void ClearForm()
        {
            txtAcademyName.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
        }
    }
}