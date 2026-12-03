using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrievanceTracker
{
    public partial class UserDashboard : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!SecurityHelper.IsUser())
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadStatistics();
                LoadMyComplaintsTracker();
                LoadGrievances(string.Empty, string.Empty, string.Empty);
            }
        }

        // Returns a Bootstrap badge CSS class based on status string
        public string GetStatusBadge(string status)
        {
            switch (status)
            {
                case "Pending":    return "badge bg-warning text-dark";
                case "Accepted":   return "badge bg-info text-dark";
                case "InProgress": return "badge bg-primary";
                case "Completed":  return "badge bg-success";
                case "Rejected":   return "badge bg-danger";
                default:           return "badge bg-secondary";
            }
        }

        private void LoadStatistics()
        {
            DatabaseHelper db = new DatabaseHelper();
            int userId = SecurityHelper.GetCurrentUserId();
            SqlParameter[] p = { new SqlParameter("@UserId", userId) };

            lblMyComplaints.Text = db.ExecuteScalar("SELECT COUNT(*) FROM Grievances WHERE UserId=@UserId", p).ToString();
            lblResolved.Text     = db.ExecuteScalar("SELECT COUNT(*) FROM Grievances WHERE UserId=@UserId AND Status='Completed'", p).ToString();
            lblPending.Text      = db.ExecuteScalar("SELECT COUNT(*) FROM Grievances WHERE UserId=@UserId AND Status IN ('Pending','Accepted','InProgress')", p).ToString();
        }

        // Status tracker — always shows ALL user's complaints, most recent first
        private void LoadMyComplaintsTracker()
        {
            DatabaseHelper db = new DatabaseHelper();
            int userId = SecurityHelper.GetCurrentUserId();

            string query = @"SELECT GrievanceId, Title, Category, Location, Status, CreatedDate
                             FROM Grievances
                             WHERE UserId = @UserId
                             ORDER BY CreatedDate DESC";

            SqlParameter[] p = { new SqlParameter("@UserId", userId) };
            DataTable dt = db.ExecuteQuery(query, p);

            if (dt.Rows.Count == 0)
            {
                rptMyComplaints.Visible = false;
                pnlNoComplaints.Visible = true;
            }
            else
            {
                rptMyComplaints.DataSource = dt;
                rptMyComplaints.DataBind();
                pnlNoComplaints.Visible = false;
            }
        }

        // Filtered grid — scoped to the logged-in user
        private void LoadGrievances(string search, string category, string status)
        {
            DatabaseHelper db = new DatabaseHelper();
            int userId = SecurityHelper.GetCurrentUserId();

            string query = @"SELECT GrievanceId, Title, Category, Location, Status, CreatedDate
                             FROM Grievances
                             WHERE UserId = @UserId
                             AND (@Search = '' OR Title LIKE '%' + @Search + '%')
                             AND (@Category = '' OR Category = @Category)
                             AND (@Status  = '' OR Status  = @Status)
                             ORDER BY CreatedDate DESC";

            SqlParameter[] parameters =
            {
                new SqlParameter("@UserId",   userId),
                new SqlParameter("@Search",   search   ?? string.Empty),
                new SqlParameter("@Category", category ?? string.Empty),
                new SqlParameter("@Status",   status   ?? string.Empty)
            };

            gvGrievances.DataSource = db.ExecuteQuery(query, parameters);
            gvGrievances.DataBind();
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            string search   = txtSearch.Text.Trim();
            string category = ddlCategoryFilter.SelectedValue;
            string status   = ddlStatusFilter.SelectedValue;

            gvGrievances.PageIndex = 0;
            LoadGrievances(search, category, status);

            // Show info bar
            bool hasFilter = !string.IsNullOrEmpty(search) || !string.IsNullOrEmpty(category) || !string.IsNullOrEmpty(status);
            lblFilterInfo.Visible = hasFilter;
            if (hasFilter)
                lblFilterInfo.Text = $"Showing filtered results — <a href='UserDashboard.aspx'>clear filters</a>";
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtSearch.Text = string.Empty;
            ddlCategoryFilter.SelectedIndex = 0;
            ddlStatusFilter.SelectedIndex   = 0;
            lblFilterInfo.Visible           = false;
            gvGrievances.PageIndex          = 0;
            LoadGrievances(string.Empty, string.Empty, string.Empty);
        }

        protected void btnNewGrievance_Click(object sender, EventArgs e)
        {
            Response.Redirect("NewGrievance.aspx");
        }

        protected void btnView_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            int grievanceId = Convert.ToInt32(btn.CommandArgument);
            Response.Redirect("ViewGrievance.aspx?id=" + grievanceId);
        }

        protected void gvGrievances_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvGrievances.PageIndex = e.NewPageIndex;
            LoadGrievances(txtSearch.Text.Trim(), ddlCategoryFilter.SelectedValue, ddlStatusFilter.SelectedValue);
        }
    }
}