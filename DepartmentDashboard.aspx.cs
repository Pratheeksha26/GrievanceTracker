using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrievanceTracker
{
    public partial class DepartmentDashboard : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!SecurityHelper.IsDepartment() && !SecurityHelper.IsAdmin())
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadStatistics();
                LoadGrievances();
            }
        }

        private void LoadStatistics()
{
    DatabaseHelper db = new DatabaseHelper();
    int departmentId = GetDepartmentId();

    if (departmentId > 0)
    {
        SqlParameter[] deptParams = new SqlParameter[] { new SqlParameter("@DeptId", departmentId) };

        string totalQuery = "SELECT COUNT(*) FROM Grievances WHERE DepartmentId=@DeptId";
        lblTotal.Text = db.ExecuteScalar(totalQuery, deptParams).ToString();

        // Remove this line if you removed the Pending card
        // string pendingQuery = "SELECT COUNT(*) FROM Grievances WHERE DepartmentId=@DeptId AND Status='Pending'";
        // lblPending.Text = db.ExecuteScalar(pendingQuery, deptParams).ToString();

        string inProgressQuery = "SELECT COUNT(*) FROM Grievances WHERE DepartmentId=@DeptId AND Status='InProgress'";
        lblInProgress.Text = db.ExecuteScalar(inProgressQuery, deptParams).ToString();

        string completedQuery = "SELECT COUNT(*) FROM Grievances WHERE DepartmentId=@DeptId AND Status='Completed'";
        lblCompleted.Text = db.ExecuteScalar(completedQuery, deptParams).ToString();
    }
}

        private int GetDepartmentId()
        {
            if (SecurityHelper.IsAdmin())
            {
                // For admin, you might want to add a dropdown to select department
                // For now, return 0 or handle differently
                return 0;
            }
            return SecurityHelper.GetCurrentDepartmentId();
        }

        private void LoadGrievances()
        {
            DatabaseHelper db = new DatabaseHelper();
            int departmentId = GetDepartmentId();

            if (departmentId > 0)
            {
                SqlParameter[] baseParams = new SqlParameter[]
                {
                    new SqlParameter("@DeptId", departmentId)
                };

                string pendingQuery = @"SELECT g.GrievanceId, g.Title, g.Location, g.CreatedDate, 
                                               u.FullName, g.Description, g.Category
                                       FROM Grievances g 
                                       INNER JOIN Users u ON g.UserId = u.UserId 
                                       WHERE g.DepartmentId=@DeptId AND g.Status='Pending'
                                       ORDER BY g.CreatedDate DESC";
                gvPending.DataSource = db.ExecuteQuery(pendingQuery, baseParams);
                gvPending.DataBind();

                string inProgressQuery = @"SELECT g.GrievanceId, g.Title, g.Location, g.CreatedDate, 
                                                  u.FullName, g.Description, g.Category
                                          FROM Grievances g 
                                          INNER JOIN Users u ON g.UserId = u.UserId 
                                          WHERE g.DepartmentId=@DeptId AND g.Status='InProgress'
                                          ORDER BY g.CreatedDate DESC";
                gvInProgress.DataSource = db.ExecuteQuery(inProgressQuery, baseParams);
                gvInProgress.DataBind();

                string completedQuery = @"SELECT g.GrievanceId, g.Title, g.Location, g.CreatedDate, 
                                                 g.UpdatedDate, u.FullName, g.Description, g.Category
                                         FROM Grievances g 
                                         INNER JOIN Users u ON g.UserId = u.UserId 
                                         WHERE g.DepartmentId=@DeptId AND g.Status='Completed'
                                         ORDER BY g.UpdatedDate DESC";
                gvCompleted.DataSource = db.ExecuteQuery(completedQuery, baseParams);
                gvCompleted.DataBind();

                string rejectedQuery = @"SELECT g.GrievanceId, g.Title, g.Location, g.CreatedDate, 
                                                g.UpdatedDate, u.FullName, g.Description, g.Category
                                         FROM Grievances g 
                                         INNER JOIN Users u ON g.UserId = u.UserId 
                                         WHERE g.DepartmentId=@DeptId AND g.Status='Rejected'
                                         ORDER BY g.UpdatedDate DESC";
                gvRejected.DataSource = db.ExecuteQuery(rejectedQuery, baseParams);
                gvRejected.DataBind();
            }
        }

        protected void gvPending_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int grievanceId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "View")
            {
                Response.Redirect("ViewGrievance.aspx?id=" + grievanceId);
            }
            else if (e.CommandName == "Accept")
            {
                // Move from Pending to InProgress
                UpdateGrievanceStatus(grievanceId, "InProgress", "Complaint accepted by department. Work started.");
            }
            else if (e.CommandName == "Reject")
            {
                // Move from Pending to Rejected
                UpdateGrievanceStatus(grievanceId, "Rejected", "Complaint rejected. Not enough information or invalid.");
            }
        }

        protected void gvInProgress_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int grievanceId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "View")
            {
                Response.Redirect("ViewGrievance.aspx?id=" + grievanceId);
            }
            else if (e.CommandName == "Complete")
            {
                // Move from InProgress to Completed
                UpdateGrievanceStatus(grievanceId, "Completed", "Complaint resolved and completed.");
            }
        }

        private void UpdateGrievanceStatus(int grievanceId, string newStatus, string comments)
        {
            DatabaseHelper db = new DatabaseHelper();

            // Update grievance status
            string updateQuery = "UPDATE Grievances SET Status=@Status, UpdatedDate=GETDATE() WHERE GrievanceId=@GrievanceId";
            SqlParameter[] updateParams = new SqlParameter[]
            {
                new SqlParameter("@Status", newStatus),
                new SqlParameter("@GrievanceId", grievanceId)
            };
            db.ExecuteNonQuery(updateQuery, updateParams);

            // Insert update record
            string insertQuery = @"INSERT INTO GrievanceUpdates (GrievanceId, Status, Comments, UpdatedBy, UpdatedDate) 
                                  VALUES (@GrievanceId, @Status, @Comments, @UpdatedBy, GETDATE())";
            SqlParameter[] insertParams = new SqlParameter[]
            {
                new SqlParameter("@GrievanceId", grievanceId),
                new SqlParameter("@Status", newStatus),
                new SqlParameter("@Comments", comments),
                new SqlParameter("@UpdatedBy", SecurityHelper.GetCurrentUserId())
            };
            db.ExecuteNonQuery(insertQuery, insertParams);

            // Refresh all data
            LoadStatistics();
            LoadGrievances();
        }



        protected void gvCompleted_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "View")
            {
                int grievanceId = Convert.ToInt32(e.CommandArgument);
                Response.Redirect("ViewGrievance.aspx?id=" + grievanceId);
            }
        }

        protected void gvRejected_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "View")
            {
                int grievanceId = Convert.ToInt32(e.CommandArgument);
                Response.Redirect("ViewGrievance.aspx?id=" + grievanceId);
            }
        }
    }
}