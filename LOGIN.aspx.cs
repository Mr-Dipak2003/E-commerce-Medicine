using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;


namespace MEDICAL_MANAGEMNT_SYSTEM
{
    public partial class LOGIN : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=DIPAK\SQLEXPRESS;Initial Catalog=MEDICAL_DB;Integrated Security=True");
        SqlCommand cmd = new SqlCommand();
        SqlDataReader dr;
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
        }

        protected void Unnamed5_Click(object sender, EventArgs e)
        {

            if (txtUserID.Text == "admin@gmail.com" && txtPass.Text == "rockstar")
            {
                Response.Redirect("addmin.aspx");
            }
            else
            {
                cmd = new SqlCommand("select mail , pass from registration where mail='" + txtUserID.Text + "' and pass ='" + txtPass.Text + "' ", con);
                cmd.ExecuteNonQuery();
                dr = cmd.ExecuteReader();
                if (dr.Read())
                {

                    Session["usernm"] = txtUserID.Text.ToString();
                    Response.Redirect("UserHome.aspx");

                }
                else
                {

                    Response.Write("<script>alert('Invalid user name and passwoard')</script>");
                }
                dr.Close();
            }
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            Response.Redirect("REGESTRATION.aspx");
        }

        protected void Unnamed4_Click(object sender, EventArgs e)
        {
            Response.Redirect("FargotPass.aspx");
        }
    }
}