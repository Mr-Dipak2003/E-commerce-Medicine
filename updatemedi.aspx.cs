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
    public partial class updatemedi : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=DIPAK\SQLEXPRESS;Initial Catalog=MEDICAL_DB;Integrated Security=True");
        SqlCommand cmd = new SqlCommand();
        SqlDataReader dr;
        SqlDataAdapter da;
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("addmedicin.aspx");
        }

        protected void Button5_Click(object sender, EventArgs e)
        {
            cmd = new SqlCommand("update medicins set genName='"+ genericname.Text+ "',powr='"+ power.Text+ "',mrp="+Convert.ToDouble(mrpp.Text) + " Where srno="+Convert.ToInt32(sno.Text)+"  ", con);
            cmd.ExecuteNonQuery();
            Response.Write("<script>alert('Record is Updated')</script>");
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            Response.Redirect("deletemedicine.aspx");
        }

        protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
        {
            da = new SqlDataAdapter("select * from medicins where genName= '" + search.Text + "' ", con);
            DataSet ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            Response.Redirect("BlockUser.aspx");
        }
    }
}