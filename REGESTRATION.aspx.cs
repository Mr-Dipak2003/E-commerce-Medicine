using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Reflection.Emit;

namespace MEDICAL_MANAGEMNT_SYSTEM
{
    public partial class _1aaaaaademo : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=Dipak\SQLEXPRESS;Initial Catalog=MEDICAL_DB;Integrated Security=True;");//Done
        SqlCommand cmd = new SqlCommand();
        SqlDataReader dr;

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            int rno = 0;
            string sno1 = "";
            cmd = new SqlCommand("select max(ShopID) from registration", con);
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

            ShopID.Text = rno.ToString();
            dr.Close();
            //String orderid;
            //orderid = DateTime.Now.Year.ToString() + DateTime.Now.Month.ToString() + DateTime.Now.Day.ToString() + DateTime.Now.Hour.ToString() + DateTime.Now.Minute.ToString() + DateTime.Now.Second.ToString() ;
            //ShopID.Text = orderid;
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            try
            {
                cmd = new SqlCommand("insert into registration values(" + Convert.ToInt32(ShopID.Text) + ",'" + firstname.Text + "','" + lastname.Text + "','" + ShopName.Text + "','" + AddressN.Text + "','" + ADDstate.Text + "','" + ADDcity.Text + "','" + ADDtal.Text + "'," + Convert.ToInt32(ADDpostalcode.Text) + ",'" + MobileNo.Text + "','" + EmailID.Text + "','" + SetPassword.Text + "')", con);
                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('regestration is complited')</script>");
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