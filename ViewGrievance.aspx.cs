using Microsoft.Owin.Security.Infrastructure;
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace GrievanceTracker
{
    public partial class ViewGrievance : Page
    {
        private int grievanceId;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!SecurityHelper.IsLoggedIn())
            {
                Response.Redirect("Login.aspx");
            }

            if (Request.QueryString["id"] != null)
            {
                grievanceId = Convert.ToInt32(Request.QueryString["id"]);

                if (!IsPostBack)
                {
                    LoadGrievanceDetails();
                    LoadUpdates();

                    // Show department actions only for department users (Not needed anymore)
                }
            }
            else
            {
                Response.Redirect("UserDashboard.aspx");
            }
        }

        private void LoadGrievanceDetails()
        {
            DatabaseHelper db = new DatabaseHelper();
            string query = @"SELECT g.*, u.FullName as UserName, d.DepartmentName 
                            FROM Grievances g 
                            INNER JOIN Users u ON g.UserId = u.UserId 
                            LEFT JOIN Departments d ON g.DepartmentId = d.DepartmentId 
                            WHERE g.GrievanceId = @GrievanceId";

            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@GrievanceId", grievanceId)
            };

            DataTable dt = db.ExecuteQuery(query, parameters);

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];

                lblGrievanceId.Text = row["GrievanceId"].ToString();
                lblTitle.Text = row["Title"].ToString();
                lblCategory.Text = row["Category"].ToString();
                lblDepartment.Text = row["DepartmentName"] != DBNull.Value ? row["DepartmentName"].ToString() : "Not Assigned";
                lblLocation.Text = row["Location"].ToString();
                lblReportedBy.Text = row["UserName"].ToString();
                lblDate.Text = Convert.ToDateTime(row["CreatedDate"]).ToString("dd-MMM-yyyy HH:mm");
                lblDescription.Text = row["Description"].ToString();

                string status = row["Status"].ToString();
                lblStatus.Text = status;

                // Set badge color based on status
                switch (status)
                {
                    case "Pending":
                        lblStatus.CssClass = "badge bg-warning";
                        break;
                    case "Accepted":
                        lblStatus.CssClass = "badge bg-info";
                        break;
                    case "InProgress":
                        lblStatus.CssClass = "badge bg-primary";
                        break;
                    case "Completed":
                        lblStatus.CssClass = "badge bg-success";
                        break;
                    case "Rejected":
                        lblStatus.CssClass = "badge bg-danger";
                        break;
                }

                if (row["ImagePath"] != DBNull.Value)
                {
                    imgGrievance.ImageUrl = row["ImagePath"].ToString();
                    divImage.Visible = true;
                }
            }
            else
            {
                lblMessage.Text = "Grievance not found.";
                lblMessage.Visible = true;
            }
        }

        private void LoadUpdates()
        {
            DatabaseHelper db = new DatabaseHelper();
            string query = @"SELECT gu.*, u.FullName 
                            FROM GrievanceUpdates gu 
                            INNER JOIN Users u ON gu.UpdatedBy = u.UserId 
                            WHERE gu.GrievanceId = @GrievanceId 
                            ORDER BY gu.UpdatedDate DESC";

            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@GrievanceId", grievanceId)
            };

            gvUpdates.DataSource = db.ExecuteQuery(query, parameters);
            gvUpdates.DataBind();
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            if (SecurityHelper.IsUser())
                Response.Redirect("UserDashboard.aspx");
            else if (SecurityHelper.IsDepartment())
                Response.Redirect("DepartmentDashboard.aspx");
            else if (SecurityHelper.IsAdmin())
                Response.Redirect("AdminDashboard.aspx");
            else
                Response.Redirect("Login.aspx");
        }
    }
}