using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FootballAcademy
{
    public partial class TeamManagement : System.Web.UI.Page
    {
        string connString = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AcademyID"] == null) Response.Redirect("Login.aspx");

            if (!IsPostBack)
            {
                LoadMatchGrid();
                LoadMatchHistory(); // Cusub
                LoadPlayerStats();
                LoadPOTM();
            }
        }

        private void LoadMatchGrid()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                string query = "SELECT PlayerID, FullName, ShirtNumber FROM Players WHERE AcademyID = @aid ORDER BY ShirtNumber ASC";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@aid", Session["AcademyID"]);
                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                gvMatchPerformance.DataSource = dt;
                gvMatchPerformance.DataBind();
            }
        }

        private void LoadMatchHistory()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                string query = @"SELECT MatchDate, OpponentName, AcademyScore, OpponentScore 
                         FROM MatchResults 
                         WHERE AcademyID = @aid 
                         AND MONTH(MatchDate) = MONTH(GETDATE()) 
                         AND YEAR(MatchDate) = YEAR(GETDATE())
                         ORDER BY MatchDate DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@aid", Session["AcademyID"]);
                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                gvMatchHistory.DataSource = dt;
                gvMatchHistory.DataBind();
            }
        }

        public string GetResultBadge(object myScore, object oppScore)
        {
            int s1 = Convert.ToInt32(myScore);
            int s2 = Convert.ToInt32(oppScore);
            if (s1 > s2) return "<span class='result-badge bg-success text-white'>W</span>";
            if (s1 < s2) return "<span class='result-badge bg-danger text-white'>L</span>";
            return "<span class='result-badge bg-warning text-dark'>D</span>";
        }

        protected void btnSaveMatch_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                con.Open();
                SqlTransaction trans = con.BeginTransaction();
                try
                {
                    string matchQ = "INSERT INTO MatchResults (OpponentName, AcademyScore, OpponentScore, AcademyID, MatchDate) VALUES (@opp, @as, @os, @aid, GETDATE()); SELECT SCOPE_IDENTITY();";
                    SqlCommand cmdMatch = new SqlCommand(matchQ, con, trans);
                    cmdMatch.Parameters.AddWithValue("@opp", txtOpponent.Text);
                    cmdMatch.Parameters.AddWithValue("@as", txtOurScore.Text);
                    cmdMatch.Parameters.AddWithValue("@os", txtOppScore.Text);
                    cmdMatch.Parameters.AddWithValue("@aid", Session["AcademyID"]);

                    int matchId = Convert.ToInt32(cmdMatch.ExecuteScalar());

                    foreach (GridViewRow row in gvMatchPerformance.Rows)
                    {
                        int pid = Convert.ToInt32(gvMatchPerformance.DataKeys[row.RowIndex].Value);
                        int g = 0, a = 0;
                        int.TryParse(((TextBox)row.FindControl("txtGoals")).Text, out g);
                        int.TryParse(((TextBox)row.FindControl("txtAssists")).Text, out a);
                        bool mvp = ((CheckBox)row.FindControl("chkMVP")).Checked;

                        if (g > 0 || a > 0 || mvp)
                        {
                            string statQ = "INSERT INTO MatchStats (MatchID, PlayerID, Goals, Assists, IsMVP) VALUES (@mid, @pid, @g, @a, @mvp)";
                            SqlCommand cmdS = new SqlCommand(statQ, con, trans);
                            cmdS.Parameters.AddWithValue("@mid", matchId);
                            cmdS.Parameters.AddWithValue("@pid", pid);
                            cmdS.Parameters.AddWithValue("@g", g);
                            cmdS.Parameters.AddWithValue("@a", a);
                            cmdS.Parameters.AddWithValue("@mvp", mvp ? 1 : 0);
                            cmdS.ExecuteNonQuery();
                        }
                    }
                    trans.Commit();

                    // --- ALERT-KA OO LA QURXIYEY ---
                    string successScript = @"
                        Swal.fire({
                            icon: 'success',
                            title: 'Match-ka waa la Keydiyey!',
                            text: 'Xogta ciyaarta iyo goolasha si guul leh ayaa loo xareeyey.',
                            background: '#10141d',
                            color: '#fff',
                            confirmButtonColor: '#00f2ff',
                            confirmButtonText: 'Hagaag',
                            backdrop: `rgba(0,0,0,0.8)`
                        }).then((result) => {
                            if (result.isConfirmed) {
                                window.location.href='TeamManagement.aspx';
                            }
                        });";
                    ScriptManager.RegisterStartupScript(this, GetType(), "msg", successScript, true);
                }
                catch (Exception ex)
                {
                    trans.Rollback();
                    // Alert-ga cillada dhacda
                    string errorScript = "Swal.fire({ icon: 'error', title: 'Cillad!', text: 'Database-ka ayaa diiday keydinta.', background: '#10141d', color: '#fff' });";
                    ScriptManager.RegisterStartupScript(this, GetType(), "err", errorScript, true);
                }
            }
        }

        private void LoadPlayerStats()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                string query = @"SELECT P.FullName, P.ShirtNumber, 
                        ISNULL(SUM(MS.Goals),0) as TotalGoals, 
                        ISNULL(SUM(MS.Assists),0) as TotalAssists,
                        SUM(CASE WHEN MS.IsMVP = 1 THEN 1 ELSE 0 END) as TotalMVP
                        FROM Players P
                        LEFT JOIN MatchStats MS ON P.PlayerID = MS.PlayerID
                        LEFT JOIN MatchResults MR ON MS.MatchID = MR.MatchID
                        WHERE P.AcademyID = @aid 
                        AND (MR.MatchID IS NULL OR (MONTH(MR.MatchDate) = MONTH(GETDATE()) AND YEAR(MR.MatchDate) = YEAR(GETDATE())))
                        GROUP BY P.FullName, P.ShirtNumber";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@aid", Session["AcademyID"]);
                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                rptPlayerStats.DataSource = dt;
                rptPlayerStats.DataBind();
            }
        }

        private void LoadPOTM()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                string query = @"SELECT TOP 5 P.FullName, 
                                SUM(MS.Goals) as TotalGoals, 
                                SUM(MS.Assists) as TotalAssists,
                                (SUM(MS.Goals)*3 + SUM(MS.Assists)*2) as PowerScore
                                FROM Players P
                                JOIN MatchStats MS ON P.PlayerID = MS.PlayerID
                                JOIN MatchResults MR ON MS.MatchID = MR.MatchID
                                WHERE MONTH(MR.MatchDate) = MONTH(GETDATE()) AND P.AcademyID = @aid
                                GROUP BY P.FullName
                                ORDER BY PowerScore DESC";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@aid", Session["AcademyID"]);
                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                gvPOTM.DataSource = dt;
                gvPOTM.DataBind();
            }
        }
    }
}