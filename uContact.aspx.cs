using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Runtime.Remoting.Metadata.W3cXsd2001;
using System.Web.Services.Description;

namespace MEDICAL_MANAGEMNT_SYSTEM
{
    public partial class uContact : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=Dipak\SQLEXPRESS;Initial Catalog=MEDICAL_DB;Integrated Security=True");
        SqlCommand cmd = new SqlCommand();
        SqlDataReader dr;
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            cmd = new SqlCommand("insert into userfeedback values('"+ usrid.Text+"','"+name.Text+"','"+ massege.Text+ "')",con);
            cmd.ExecuteNonQuery();
         
            Response.Write("<script>alert('Thank You For Your Feedback')</script>");
        }
    }
}