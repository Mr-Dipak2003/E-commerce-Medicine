using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MEDICAL_MANAGEMNT_SYSTEM.reports
{
    public partial class medicinReport : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=Dipak\SQLEXPRESS;Initial Catalog=MEDICAL_DB;Integrated Security=True;");
        SqlCommand cmd = new SqlCommand();
        SqlDataReader dr;
        SqlDataAdapter da = new SqlDataAdapter();

        protected void Page_Load(object sender, EventArgs e)
        {
          
           // TextBox3.Text = dt;
            con.Open();
           
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
           // TextBox3.Text = DateTime.Now.ToString("dd-MMM-yyyy");
            da = new SqlDataAdapter("select AddDate,genName,brandnm,drugcls,uses,warning,MFRDate,EXPDate,Quantity,powr,mrp,img from medicins", con);
            DataSet ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds;
            GridView1.DataBind();

        }

        protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
        {
            String dt1,dt2;
            dt1 = TextBox1.Text;
            dt2 = TextBox2.Text;
            da = new SqlDataAdapter("select AddDate,genName,brandnm,drugcls,uses,warning,MFRDate,EXPDate,Quantity,powr,mrp,img from medicins where AddDate  between '"+ dt1 + "'  and '" + dt1 + "'  ", con);
            DataSet ds = new DataSet();  
            da.Fill(ds);
            GridView1.DataSource = ds;
            GridView1.DataBind();

        }
    }
}