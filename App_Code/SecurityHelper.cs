using System;
using System.Security.Cryptography;
using System.Text;
using System.Web;

namespace GrievanceTracker
{
    public static class SecurityHelper
    {
        public static string HashPassword(string password)
        {
            using (SHA256 sha256 = SHA256.Create())
            {
                byte[] bytes = sha256.ComputeHash(Encoding.UTF8.GetBytes(password));
                StringBuilder builder = new StringBuilder();
                for (int i = 0; i < bytes.Length; i++)
                {
                    builder.Append(bytes[i].ToString("x2"));
                }
                return builder.ToString();
            }
        }

        public static bool IsLoggedIn()
        {
            return HttpContext.Current != null && HttpContext.Current.Session["UserId"] != null;
        }

        public static bool IsUser()
        {
            return HttpContext.Current != null &&
                   HttpContext.Current.Session["UserType"] != null &&
                   HttpContext.Current.Session["UserType"].ToString() == "User";
        }

        public static bool IsDepartment()
        {
            return HttpContext.Current != null &&
                   HttpContext.Current.Session["UserType"] != null &&
                   HttpContext.Current.Session["UserType"].ToString() == "Department";
        }

        public static bool IsAdmin()
        {
            return HttpContext.Current != null &&
                   HttpContext.Current.Session["UserType"] != null &&
                   HttpContext.Current.Session["UserType"].ToString() == "Admin";
        }

        public static int GetCurrentUserId()
        {
            if (HttpContext.Current != null && HttpContext.Current.Session["UserId"] != null)
            {
                return Convert.ToInt32(HttpContext.Current.Session["UserId"]);
            }
            return 0;
        }

        public static string GetCurrentUserName()
        {
            if (HttpContext.Current != null && HttpContext.Current.Session["FullName"] != null)
            {
                return HttpContext.Current.Session["FullName"].ToString();
            }
            return string.Empty;
        }

        public static string GetCurrentUserType()
        {
            if (HttpContext.Current != null && HttpContext.Current.Session["UserType"] != null)
            {
                return HttpContext.Current.Session["UserType"].ToString();
            }
            return string.Empty;
        }

        public static int GetCurrentDepartmentId()
        {
            if (HttpContext.Current != null && HttpContext.Current.Session["DepartmentId"] != null)
            {
                return Convert.ToInt32(HttpContext.Current.Session["DepartmentId"]);
            }
            return 0;
        }
    }
}