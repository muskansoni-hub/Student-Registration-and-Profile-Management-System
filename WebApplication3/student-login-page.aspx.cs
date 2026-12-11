
using System;
using System.Web;
using System.Web.UI;

namespace WebApplication3
{
    public partial class WebForm3 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                HttpCookie cookie = Request.Cookies["StudentEmail"];

                if (cookie != null)
                {
                    txtLoginEmail.Text = cookie.Value;
                    chkRememberEmail.Checked = true;
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                if (txtLoginEmail.Text == "student@gmail.com" &&
                    txtLoginPassword.Text == "12345")
                {
                    Session["StudentEmail"] = txtLoginEmail.Text;

                    if (chkRememberEmail.Checked)
                    {
                        HttpCookie cookie = new HttpCookie("StudentEmail");
                        cookie.Value = txtLoginEmail.Text;
                        cookie.Expires = DateTime.Now.AddDays(7);
                        Response.Cookies.Add(cookie);
                    }
                    else
                    {
                        if (Request.Cookies["StudentEmail"] != null)
                        {
                            HttpCookie cookie = new HttpCookie("StudentEmail");
                            cookie.Expires = DateTime.Now.AddDays(-1);
                            Response.Cookies.Add(cookie);
                        }
                    }

                    Response.Redirect("student-dashboard-page.aspx");
                }
                else
                {
                    lblLoginMessage.Text = "Invalid Email or Password!";
                }
            }
        }
    }
}

