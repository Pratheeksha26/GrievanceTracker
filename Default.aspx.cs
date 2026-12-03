using System;
using System.Web.UI;

namespace GrievanceTracker
{
    public partial class Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Redirect to appropriate dashboard if already logged in
            if (Session["UserId"] != null)
            {
                string userType = Session["UserType"]?.ToString();
                switch (userType)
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
        }
    }
}