using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MEDICAL_MANAGEMNT_SYSTEM
{
    public partial class BlockUser : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=Dipak\SQLEXPRESS;Initial Catalog=MEDICAL_DB;Integrated Security=True;");
        SqlCommand cmd = new SqlCommand();
        SqlDataReader dr;
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
        }

        protected void Button5_Click(object sender, EventArgs e)
        {
            try
            {
                cmd = new SqlCommand("delete from registration where ShopID=" + Convert.ToInt32(sno.Text) + " and mail='" + mail.Text + "' ", con);
                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('Your One Customer Is Blocked')</script>");
            }
            catch
            {
                Response.Write("<script>alert('Invalid Shop ID or Email')</script>");
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("addmedicin.aspx");
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Response.Redirect("updatemedi.aspx");
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            Response.Redirect("deletemedicine.aspx");
        }
    }
}