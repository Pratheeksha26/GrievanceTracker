using System;
using System.Web.UI;

namespace GrievanceTracker
{
    public partial class Site : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["FullName"] != null)
                {
                    lblWelcome.Text = "Welcome, " + Session["FullName"].ToString();
                    lblWelcome.Visible = true;

                    // Set dashboard link based on user type
                    string userType = Session["UserType"]?.ToString();
                    switch (userType)
                    {
                        case "User":
                            hlDashboard.NavigateUrl = "UserDashboard.aspx";
                            hlDashboard.Text = "My Dashboard";
                            hlDashboard.Visible = true;
                            break;
                        case "Department":
                            hlDashboard.NavigateUrl = "DepartmentDashboard.aspx";
                            hlDashboard.Text = "Department Dashboard";
                            hlDashboard.Visible = true;
                            break;
                        case "Admin":
                            hlDashboard.NavigateUrl = "AdminDashboard.aspx";
                            hlDashboard.Text = "Admin Dashboard";
                            hlDashboard.Visible = true;
                            break;
                    }
                }
                else
                {
                    Response.Redirect("Login.aspx");
                }
            }
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}