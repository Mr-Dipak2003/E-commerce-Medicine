using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;


namespace MEDICAL_MANAGEMNT_SYSTEM
{
    public partial class productos : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=DIPAK\SQLEXPRESS;Initial Catalog=MEDICAL_DB;Integrated Security=True");
        SqlCommand cmd = new SqlCommand();
        SqlDataAdapter da;
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();            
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

        protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
        {
            da= new SqlDataAdapter("select * from medicins where genName= '"+search.Text+"' ",con);
            DataSet ds = new DataSet();
            da.Fill(ds);
            GridView2.DataSource= ds;
            GridView2.DataBind();

        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            Response.Redirect("BlockUser.aspx");
        }
    }
}