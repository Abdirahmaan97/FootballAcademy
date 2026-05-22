using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace FootballAcademy
{
    public partial class ChangePassword : System.Web.UI.Page
    {
        string connString = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Hubi in qofka soo galay uu yahay Academy-ga saxda ah
            
        }

        // TALLAABADA 1AAD: Hubi Email-ka si loo diro Code-ka
        protected void btnVerifyEmail_Click(object sender, EventArgs e)
        {
            string inputEmail = txtVerifyEmail.Text.Trim();
            int currentAcademyID = Convert.ToInt32(Session["AcademyID"]);

            using (SqlConnection con = new SqlConnection(connString))
            {
                // Hubi in Email-ka la geliyey uu yahay midka academy-gan u diwaangashan
                string query = "SELECT COUNT(*) FROM Academies WHERE AcademyEmail = @email AND AcademyID = @id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@email", inputEmail);
                cmd.Parameters.AddWithValue("@id", currentAcademyID);
                con.Open();

                int matchCount = (int)cmd.ExecuteScalar();

                if (matchCount > 0)
                {
                    // Dhali code 6-digit ah
                    Random random = new Random();
                    string otp = random.Next(100000, 999999).ToString();
                    Session["GeneratedOTP"] = otp;

                    // Muuji Code-ka (Halkan waxaad dambe ka gelin kartaa SMTP email-ka rasmiga ah)
                    string msg = $"Swal.fire({{ title: 'Code-kaaga', text: 'Waa kan code-kaaga: {otp}', icon: 'info', background: '#1e293b', color: '#fff' }});";
                    ScriptManager.RegisterStartupScript(this, GetType(), "otpSent", msg, true);

                    mvChangePass.ActiveViewIndex = 1; // Gudbi halka Code-ka laga geliyo
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "err", "Swal.fire({ title: 'Cilad', text: 'Email-ka aad gelisay maahan midka kuu diwaangashan!', icon: 'error', background: '#1e293b', color: '#fff' });", true);
                }
            }
        }

        // TALLAABADA 2AAD: Hubi Code-ka 6-da xaraf ah
        protected void btnVerifyOTP_Click(object sender, EventArgs e)
        {
            if (txtOTP.Text == Session["GeneratedOTP"].ToString())
            {
                mvChangePass.ActiveViewIndex = 2; // Gudbi halka password-ka cusub laga geliyo
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "err", "Swal.fire('Code-ka waa khalad!', '', 'error');", true);
            }
        }

        // TALLAABADA 3AAD: Kaydi Password-ka ay Academy-du iskeed u dooratay
        protected void btnFinalChange_Click(object sender, EventArgs e)
        {
            if (txtNewPass.Text != txtConfirmPass.Text)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "err", "Swal.fire('Password-yadu isma laha!', '', 'error');", true);
                return;
            }

            using (SqlConnection con = new SqlConnection(connString))
            {
                // Halkan ayaan ku cusboonaysiinaynaa password-ka ay academy-du hadda samaysatay
                string query = "UPDATE Academies SET AcademyPassword = @newPass WHERE AcademyID = @id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@newPass", txtNewPass.Text);
                cmd.Parameters.AddWithValue("@id", Session["AcademyID"]);

                con.Open();
                cmd.ExecuteNonQuery();

                // Ka dib markuu bedesho, saar system-ka si uu ugu soo galo kan cusub
                Session.Clear();
                string successMsg = "Swal.fire({ title: 'Guul!', text: 'Password-kaagii si guul leh ayaad u bedelatay. Hadda soo gal adoo isticmaalaya password-kaaga cusub.', icon: 'success' }).then(() => { window.location.href='Login.aspx'; });";
                ScriptManager.RegisterStartupScript(this, GetType(), "done", successMsg, true);
            }
        }
    }
}