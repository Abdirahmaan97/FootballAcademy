using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace FootballAcademy
{
    public partial class PlayerOfTheYear : System.Web.UI.Page
    {
        string connString = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AcademyID"] == null) Response.Redirect("Login.aspx");

            if (!IsPostBack)
            {
                LoadPOTYData();
            }
        }

        private void LoadPOTYData()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                // Xisaabinta POTY iyadoo la eegayo guulaha Monthly POTM
                string query = @"
                    WITH MonthlyStats AS (
                        SELECT 
                            P.PlayerID, 
                            P.FullName,
                            MONTH(MR.MatchDate) as M_Month,
                            SUM(MS.Goals) as G,
                            SUM(MS.Assists) as A,
                            (SUM(MS.Goals)*3 + SUM(MS.Assists)*2) as PScore,
                            ROW_NUMBER() OVER (PARTITION BY MONTH(MR.MatchDate) ORDER BY (SUM(MS.Goals)*3 + SUM(MS.Assists)*2) DESC) as RankNum
                        FROM Players P
                        JOIN MatchStats MS ON P.PlayerID = MS.PlayerID
                        JOIN MatchResults MR ON MS.MatchID = MR.MatchID
                        WHERE YEAR(MR.MatchDate) = YEAR(GETDATE()) AND P.AcademyID = @aid
                        GROUP BY P.PlayerID, P.FullName, MONTH(MR.MatchDate)
                    )
                    SELECT 
                        FullName, 
                        COUNT(*) as POTMWins,
                        SUM(G) as TotalGoals, 
                        SUM(A) as TotalAssists 
                    FROM MonthlyStats 
                    WHERE RankNum = 1 
                    GROUP BY FullName 
                    ORDER BY POTMWins DESC, TotalGoals DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@aid", Session["AcademyID"]);
                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);

                gvPOTY.DataSource = dt;
                gvPOTY.DataBind();
            }
        }

        protected string GetRankClass(int index)
        {
            if (index == 0) return "rank-badge gold";
            if (index == 1) return "rank-badge silver";
            if (index == 2) return "rank-badge bronze";
            return "rank-badge bg-dark text-muted border border-secondary";
        }
    }
}