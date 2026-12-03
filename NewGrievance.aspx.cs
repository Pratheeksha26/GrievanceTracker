using Microsoft.Owin.Security.Infrastructure;
using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace GrievanceTracker
{
    public partial class NewGrievance : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!SecurityHelper.IsUser())
            {
                Response.Redirect("Login.aspx");
            }
        }

        protected void ddlCategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            string category = ddlCategory.SelectedValue;
            if (!string.IsNullOrEmpty(category))
            {
                DatabaseHelper db = new DatabaseHelper();
                string query = "SELECT DepartmentName FROM Departments WHERE DepartmentType=@Category AND IsActive=1";
                SqlParameter[] parameters = new SqlParameter[] { new SqlParameter("@Category", category) };

                object result = db.ExecuteScalar(query, parameters);
                if (result != null)
                {
                    lblDepartment.Text = result.ToString();
                }
                else
                {
                    lblDepartment.Text = "No department assigned for this category";
                }
            }
            else
            {
                lblDepartment.Text = "Will be assigned automatically";
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                if (Page.IsValid)
                {
                    string imagePath = "";

                    // Handle image upload
                    if (fuImage.HasFile)
                    {
                        string fileName = Guid.NewGuid().ToString() + Path.GetExtension(fuImage.FileName);
                        string folderPath = Server.MapPath("~/Uploads/");

                        if (!Directory.Exists(folderPath))
                            Directory.CreateDirectory(folderPath);

                        fuImage.SaveAs(Path.Combine(folderPath, fileName));
                        imagePath = "~/Uploads/" + fileName;
                    }

                    // Get department ID
                    DatabaseHelper db = new DatabaseHelper();
                    int departmentId = 0;
                    string deptQuery = "SELECT DepartmentId FROM Departments WHERE DepartmentType=@Category AND IsActive=1";
                    SqlParameter[] deptParams = new SqlParameter[] { new SqlParameter("@Category", ddlCategory.SelectedValue) };

                    object deptResult = db.ExecuteScalar(deptQuery, deptParams);
                    if (deptResult != null)
                        departmentId = Convert.ToInt32(deptResult);

                    // Insert grievance
                    string insertQuery = @"INSERT INTO Grievances (UserId, DepartmentId, Title, Description, Category, 
                                         Location, ImagePath, Status, CreatedDate) 
                                         VALUES (@UserId, @DepartmentId, @Title, @Description, @Category, 
                                         @Location, @ImagePath, 'Pending', GETDATE())";

                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@UserId", SecurityHelper.GetCurrentUserId()),
                        new SqlParameter("@DepartmentId", departmentId == 0 ? (object)DBNull.Value : departmentId),
                        new SqlParameter("@Title", txtTitle.Text.Trim()),
                        new SqlParameter("@Description", txtDescription.Text.Trim()),
                        new SqlParameter("@Category", ddlCategory.SelectedValue),
                        new SqlParameter("@Location", txtLocation.Text.Trim()),
                        new SqlParameter("@ImagePath", string.IsNullOrEmpty(imagePath) ? (object)DBNull.Value : imagePath)
                    };

                    int result = db.ExecuteNonQuery(insertQuery, parameters);

                    if (result > 0)
                    {
                        Response.Redirect("UserDashboard.aspx?submitted=true");
                    }
                    else
                    {
                        lblMessage.Text = "Failed to submit complaint. Please try again.";
                        lblMessage.Visible = true;
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.Visible = true;
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("UserDashboard.aspx");
        }
    }
}