using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FootballAcademy
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Wax kasta oo aad rabto inay dhacaan marka bogga la furo
            if (!IsPostBack)
            {
                // Tusaale: Inaad hubiso haddii uu user-ku horay u Login ahaa
                if (Session["AcademyID"] != null)
                {
                    // Haddii uu login yahay, u dir dashboard-ka si toos ah
                    // Response.Redirect("AcademyDashboard.aspx");
                }
            }
        }

        protected void btnGetStarted_Click(object sender, EventArgs e)
        {
            // Marka la gujiyo "Explore Features", ku rid qaybta features-ka
            Response.Redirect("#features");
        }
    }
}