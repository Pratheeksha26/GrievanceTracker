using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Diagnostics;

namespace GrievanceTracker
{
    public partial class Login : Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string plainPassword = txtPassword.Text;
            string hashedPassword = SecurityHelper.HashPassword(plainPassword);
            string userType = ddlUserType.SelectedValue;

            // Debug output
            Debug.WriteLine("=== LOGIN ATTEMPT ===");
            Debug.WriteLine($"Username: {username}");
            Debug.WriteLine($"Plain Password: {plainPassword}");
            Debug.WriteLine($"Hashed Password: {hashedPassword}");
            Debug.WriteLine($"Hashed Password Length: {hashedPassword.Length}");
            Debug.WriteLine($"Selected UserType: {userType}");

            DatabaseHelper db = new DatabaseHelper();

            // First, check if user exists without password filter
            string checkQuery = "SELECT UserId, Username, Password, UserType, IsActive FROM Users WHERE Username=@Username";
            SqlParameter[] checkParams = new SqlParameter[] { new SqlParameter("@Username", username) };

            DataTable checkDt = db.ExecuteQuery(checkQuery, checkParams);

            if (checkDt.Rows.Count > 0)
            {
                DataRow row = checkDt.Rows[0];
                Debug.WriteLine("=== USER FOUND IN DATABASE ===");
                Debug.WriteLine($"Stored Password: {row["Password"]}");
                Debug.WriteLine($"Stored Password Length: {row["Password"].ToString().Length}");
                Debug.WriteLine($"Stored UserType: {row["UserType"]}");
                Debug.WriteLine($"IsActive: {row["IsActive"]}");

                bool passwordMatch = (row["Password"].ToString() == hashedPassword);
                Debug.WriteLine($"Password Match: {passwordMatch}");

                bool userTypeMatch = (row["UserType"].ToString() == userType);
                Debug.WriteLine($"UserType Match: {userTypeMatch}");
            }
            else
            {
                Debug.WriteLine("=== USER NOT FOUND IN DATABASE ===");
            }

            // Query by username + password + active — UserType is read from the DB, NOT the dropdown.
            // This lets admins log in without the Admin option being visible in the UI.
            string query = @"SELECT UserId, FullName, UserType, DepartmentId 
                            FROM Users 
                            WHERE Username=@Username 
                            AND Password=@Password 
                            AND IsActive=1";

            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@Username", username),
                new SqlParameter("@Password", hashedPassword)
            };

            DataTable dt = db.ExecuteQuery(query, parameters);

            if (dt.Rows.Count > 0)
            {
                // Always trust the DB UserType, not the dropdown
                string actualUserType = dt.Rows[0]["UserType"].ToString();

                // For non-admin users, the dropdown selection must match their actual role
                // (prevents a User account from logging in with "Department" selected)
                if (actualUserType != "Admin" && actualUserType != userType)
                {
                    lblMessage.Text = "Invalid username or password!";
                    lblMessage.Visible = true;
                    return;
                }

                Debug.WriteLine("=== LOGIN SUCCESSFUL ===");
                Session["UserId"]   = dt.Rows[0]["UserId"];
                Session["FullName"] = dt.Rows[0]["FullName"];
                Session["UserType"] = actualUserType;

                if (dt.Rows[0]["DepartmentId"] != DBNull.Value)
                    Session["DepartmentId"] = dt.Rows[0]["DepartmentId"];

                switch (actualUserType)
                {
                    case "User":
                        Response.Redirect("UserDashboard.aspx");
                        break;
                    case "Department":
                        Response.Redirect("DepartmentDashboard.aspx");
                        break;
                    case "Admin":
                        Response.Redirect("AdminDashboard.aspx");
                        break;
                }
            }
            else
            {
                Debug.WriteLine("=== LOGIN FAILED ===");
                lblMessage.Text = "Invalid username or password!";
                lblMessage.Visible = true;
            }
        }
    }
}