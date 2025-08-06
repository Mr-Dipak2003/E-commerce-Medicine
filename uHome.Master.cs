using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MEDICAL_MANAGEMNT_SYSTEM
{
    public partial class uHome : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["usernm"] == null)
            {
                Response.Redirect("LOGIN.aspx");
            }
            else
            {
                Label1.Text = Session["usernm"].ToString();
            }
        }
    }
}