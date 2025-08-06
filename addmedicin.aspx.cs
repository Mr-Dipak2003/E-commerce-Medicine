using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace MEDICAL_MANAGEMNT_SYSTEM
{
    public partial class addmedicin : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=DIPAK\SQLEXPRESS;Initial Catalog=MEDICAL_DB;Integrated Security=True");
        SqlCommand cmd = new SqlCommand();
        SqlDataAdapter da;
        SqlDataReader dr;
        String path = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
           // Label12.Text = DateTime.Now.ToString("dd-MMM-yyyy");
            Label12.Text = DateTime.Now.ToString("yyyy-MM-dd");

            int rno = 0;
            string sno1 = "";
            cmd = new SqlCommand("select max(srno) from medicins", con);
            cmd.ExecuteNonQuery();
            dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                sno1 = dr[0].ToString();
                if (sno1 == "")
                {
                    rno = 1;
                }
                else
                {
                    rno = Convert.ToInt32(sno1) + 1;

                }
            }

            sno.Text = rno.ToString();
            dr.Close();
        }

        protected void Button5_Click(object sender, EventArgs e)
        {
            string finename = Fileimg.FileName;
            Fileimg.PostedFile.SaveAs(Server.MapPath("~\\images\\" + "\\"+finename.Trim()));
            path = "~\\images\\" + "\\" + finename.Trim();

            cmd = new SqlCommand("insert into medicins values('"+ Label12.Text+ "'," + Convert.ToInt32(sno.Text) + ",'"+ GenericName.Text+ "','"+ BrandNames.Text+"','"+ DrugClass.Text+"','"+ uses.Text+ "','"+ warning.Text+"','"+ sideeffect.Text+"','"+ mfrdate.Text+ "','"+ expdate.Text + "',"+Convert.ToInt32(quantity.Text) +",'"+ power.Text+"',"+Convert.ToDouble(mrp.Text)+",'"+path+"')", con);
            cmd.ExecuteNonQuery();
            Response.Write("<script>alert('Medicine is saved')</script>");
            
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Response.Redirect("updatemedi.aspx");
        }

        protected void Button1_Click(object sender, EventArgs e)
        {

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
    }
}