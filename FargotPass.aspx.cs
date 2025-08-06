using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.EnterpriseServices;

namespace MEDICAL_MANAGEMNT_SYSTEM
{
    public partial class FargotPass : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=Dipak\SQLEXPRESS;Initial Catalog=MEDICAL_DB;Integrated Security=True;");
        SqlCommand cmd = new SqlCommand();
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            try
            {
                cmd = new SqlCommand("update registration set pass='" + confpass.Text + "' where mail='" + UserName.Text + "'  ", con);
                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('Your Password Is Changed')</script>");
            }
            catch
            {
                Response.Write("<script>alert('Please Fill All Form Proparly')</script>");
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Response.Redirect("LOGIN.aspx");
        }
    }
}