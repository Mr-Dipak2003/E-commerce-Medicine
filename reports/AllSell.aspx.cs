using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MEDICAL_MANAGEMNT_SYSTEM.reports
{
    public partial class AllSell : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=Dipak\SQLEXPRESS;Initial Catalog=MEDICAL_DB;Integrated Security=True;");
        SqlCommand cmd = new SqlCommand();
        SqlDataReader dr;
        SqlDataAdapter da = new SqlDataAdapter();
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            da = new SqlDataAdapter("select orderid,quantity,genName,srno,sno,dateoforder,mrp from orderdetails", con);
            DataSet ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
        {
            String dt1, dt2;
            dt1 = TextBox1.Text;
            dt2 = TextBox2.Text;
            da = new SqlDataAdapter("select orderid,quantity,genName,srno,sno,dateoforder,mrp from orderdetails where dateoforder  between '" + dt1 + "'  and '" + dt1 + "'  ", con);
            DataSet ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
        {
            da = new SqlDataAdapter("select orderid,quantity,genName,srno,sno,dateoforder,mrp from orderdetails where genName='"+TextBox3.Text+"'   ", con);
            DataSet ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }
    }
}