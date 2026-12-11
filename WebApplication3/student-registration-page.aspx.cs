using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication3
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                Session["StudentEmail"] = txtEmail.Text.Trim();
                Session["StudentName"] = txtName.Text.Trim();

                Response.Redirect("student-dashboard-page.aspx");
            }

        }
    }

}
