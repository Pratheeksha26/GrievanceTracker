using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrievanceTracker
{
    public partial class AdminDashboard : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!SecurityHelper.IsAdmin())
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadStatistics();
                LoadUsers();
                LoadDepartments();
                LoadComplaints();
            }
        }

        private void LoadStatistics()
        {
            DatabaseHelper db = new DatabaseHelper();

            lblTotalUsers.Text = db.ExecuteScalar("SELECT COUNT(*) FROM Users").ToString();
            lblTotalComplaints.Text = db.ExecuteScalar("SELECT COUNT(*) FROM Grievances").ToString();
            lblPending.Text = db.ExecuteScalar("SELECT COUNT(*) FROM Grievances WHERE Status IN ('Pending', 'InProgress')").ToString();
            lblDepartments.Text = db.ExecuteScalar("SELECT COUNT(*) FROM Departments WHERE IsActive=1").ToString();
        }

        private void LoadUsers()
        {
            DatabaseHelper db = new DatabaseHelper();
            string query = "SELECT UserId, Username, FullName, Email, UserType, IsActive, CreatedDate FROM Users ORDER BY CreatedDate DESC";
            gvUsers.DataSource = db.ExecuteQuery(query);
            gvUsers.DataBind();
        }

        private void LoadDepartments()
        {
            DatabaseHelper db = new DatabaseHelper();
            string query = "SELECT * FROM Departments ORDER BY DepartmentName";
            gvDepartments.DataSource = db.ExecuteQuery(query);
            gvDepartments.DataBind();
        }

        private void LoadComplaints()
        {
            DatabaseHelper db = new DatabaseHelper();
            string query = @"SELECT g.GrievanceId, g.Title, g.Category, g.Status, g.CreatedDate, u.FullName 
                            FROM Grievances g 
                            INNER JOIN Users u ON g.UserId = u.UserId 
                            ORDER BY g.CreatedDate DESC";
            gvComplaints.DataSource = db.ExecuteQuery(query);
            gvComplaints.DataBind();
        }

        protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int userId = Convert.ToInt32(e.CommandArgument);
            DatabaseHelper db = new DatabaseHelper();

            if (e.CommandName == "Activate" || e.CommandName == "Deactivate")
            {
                bool activate = e.CommandName == "Activate";
                string query = "UPDATE Users SET IsActive=@IsActive WHERE UserId=@UserId";

                // Create fresh parameters for this query
                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@IsActive", activate ? 1 : 0),
                    new SqlParameter("@UserId", userId)
                };

                db.ExecuteNonQuery(query, parameters);
                LoadUsers(); // Refresh the grid
            }
        }

        protected void gvDepartments_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int deptId = Convert.ToInt32(e.CommandArgument);
            DatabaseHelper db = new DatabaseHelper();

            if (e.CommandName == "Activate" || e.CommandName == "Deactivate")
            {
                bool activate = e.CommandName == "Activate";
                string query = "UPDATE Departments SET IsActive=@IsActive WHERE DepartmentId=@DepartmentId";

                // Create fresh parameters for this query
                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@IsActive", activate ? 1 : 0),
                    new SqlParameter("@DepartmentId", deptId)
                };

                db.ExecuteNonQuery(query, parameters);
                LoadDepartments(); // Refresh the grid
                LoadStatistics(); // Update statistics
            }
        }

        protected void btnAddDept_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(txtDeptName.Text) && !string.IsNullOrEmpty(txtDeptType.Text))
            {
                DatabaseHelper db = new DatabaseHelper();
                string query = "INSERT INTO Departments (DepartmentName, DepartmentType) VALUES (@Name, @Type)";

                // Create fresh parameters for this query
                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@Name", txtDeptName.Text.Trim()),
                    new SqlParameter("@Type", txtDeptType.Text.Trim())
                };

                db.ExecuteNonQuery(query, parameters);

                txtDeptName.Text = "";
                txtDeptType.Text = "";
                LoadDepartments();
                LoadStatistics();
            }
        }

        protected void btnView_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            int grievanceId = Convert.ToInt32(btn.CommandArgument);
            Response.Redirect("ViewGrievance.aspx?id=" + grievanceId);
        }

        protected void gvComplaints_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvComplaints.PageIndex = e.NewPageIndex;
            LoadComplaints();
        }
    }
}