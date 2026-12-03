using Microsoft.Owin.Security.Infrastructure;
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace GrievanceTracker
{
    public partial class Register : Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                DatabaseHelper db = new DatabaseHelper();

                // Check if username exists
                string checkQuery = "SELECT COUNT(*) FROM Users WHERE Username=@Username";
                SqlParameter[] checkParams = new SqlParameter[]
                {
                    new SqlParameter("@Username", txtUsername.Text.Trim())
                };

                int count = Convert.ToInt32(db.ExecuteScalar(checkQuery, checkParams));

                if (count > 0)
                {
                    lblMessage.Text = "Username already exists!";
                    lblMessage.Visible = true;
                    return;
                }

                // Insert new user
                string insertQuery = @"INSERT INTO Users (Username, Password, Email, FullName, UserType) 
                                      VALUES (@Username, @Password, @Email, @FullName, 'User')";

                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@Username", txtUsername.Text.Trim()),
                    new SqlParameter("@Password", SecurityHelper.HashPassword(txtPassword.Text)),
                    new SqlParameter("@Email", txtEmail.Text.Trim()),
                    new SqlParameter("@FullName", txtFullName.Text.Trim())
                };

                int result = db.ExecuteNonQuery(insertQuery, parameters);

                if (result > 0)
                {
                    Response.Redirect("Login.aspx?registered=true");
                }
                else
                {
                    lblMessage.Text = "Registration failed. Please try again.";
                    lblMessage.Visible = true;
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.Visible = true;
            }
        }
    }
}