using System;
using System.Web.UI;



namespace WebApplication3
{
    public partial class Profile : System.Web.UI.Page
    {
        protected System.Web.UI.WebControls.Label lblStudentID;
        protected System.Web.UI.WebControls.Label lblName;
        protected System.Web.UI.WebControls.Label lblEmail;
        protected System.Web.UI.WebControls.Label lblCourse;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string studentID = Request.QueryString["id"];

                if (!string.IsNullOrEmpty(studentID))
                {
                    string cacheKey = "StudentProfile_" + studentID;

                    if (Cache[cacheKey] == null)
                    {
                        string[] studentDetails = {
                    "Muskan Soni",
                    "student@gmail.com",
                    "BCA"
                };

                        Cache.Insert(
                            cacheKey,
                            studentDetails,
                            null,
                            DateTime.Now.AddMinutes(10),
                            System.Web.Caching.Cache.NoSlidingExpiration
                        );
                    }

                    string[] details = (string[])Cache[cacheKey];

                    lblStudentID.Text = "Student ID: " + studentID;
                    lblName.Text = "Name: " + details[0];
                    lblEmail.Text = "Email: " + details[1];
                    lblCourse.Text = "Course: " + details[2];
                }
                else
                {
                    lblStudentID.Text = "Student ID not found!";
                }
            }
        }
    }
}
