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
    public partial class chackout : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=Dipak\SQLEXPRESS;Initial Catalog=MEDICAL_DB;Integrated Security=True");
        SqlCommand cmd = new SqlCommand();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                DataTable dt = new DataTable();
                DataRow dr;
                dt.Columns.Add("sno");
                dt.Columns.Add("srno");
                dt.Columns.Add("genName");
                dt.Columns.Add("quantity");
                dt.Columns.Add("mrp");
                dt.Columns.Add("totalprice");
                dt.Columns.Add("img");

                if (Request.QueryString["id"] != null)
                {
                    if (Session["Buyitems"] == null)
                    {
                        dr = dt.NewRow();
                        String mycon = "Data Source=Dipak\\SQLEXPRESS;Initial Catalog=MEDICAL_DB;Integrated Security=True";
                        SqlConnection scon = new SqlConnection(mycon);
                        String myquery = "select * from medicins where srno=" + Request.QueryString["id"];
                        SqlCommand cmd = new SqlCommand();
                        cmd.CommandText = myquery;
                        cmd.Connection = scon;
                        SqlDataAdapter da = new SqlDataAdapter();
                        da.SelectCommand = cmd;
                        DataSet ds = new DataSet();
                        da.Fill(ds);
                        dr["sno"] = 1;
                        dr["srno"] = ds.Tables[0].Rows[0]["srno"].ToString();
                        dr["genName"] = ds.Tables[0].Rows[0]["genName"].ToString();
                        dr["img"] = ds.Tables[0].Rows[0]["img"].ToString();
                        dr["quantity"] = Request.QueryString["quantity"];
                        dr["mrp"] = ds.Tables[0].Rows[0]["mrp"].ToString();
                        Double mrp = Convert.ToDouble(ds.Tables[0].Rows[0]["mrp"].ToString());
                        int quantity = Convert.ToInt16(Request.QueryString["quantity"].ToString());
                        Double totalprice = mrp * quantity;
                        dr["totalprice"] = totalprice;

                        dt.Rows.Add(dr);
                        GridView1.DataSource = dt;
                        GridView1.DataBind();

                        Session["buyitems"] = dt;
                        GridView1.FooterRow.Cells[5].Text = "Total Amount";
                        GridView1.FooterRow.Cells[6].Text = grandtotal().ToString();
                        Response.Redirect("AddtoCart.aspx");
                    }
                    else
                    {
                        dt = (DataTable)Session["buyitems"];
                        int sr;
                        sr = dt.Rows.Count;

                        dr = dt.NewRow();
                        String mycon = "Data Source=Dipak\\SQLEXPRESS;Initial Catalog=MEDICAL_DB;Integrated Security=True";
                        SqlConnection scon = new SqlConnection(mycon);
                        String myquery = "select * from medicins where srno=" + Request.QueryString["id"];
                        SqlCommand cmd = new SqlCommand();
                        cmd.CommandText = myquery;
                        cmd.Connection = scon;
                        SqlDataAdapter da = new SqlDataAdapter();
                        da.SelectCommand = cmd;
                        DataSet ds = new DataSet();
                        da.Fill(ds);
                        dr["sno"] = sr + 1;
                        dr["srno"] = ds.Tables[0].Rows[0]["srno"].ToString();
                        dr["genName"] = ds.Tables[0].Rows[0]["genName"].ToString();
                        dr["img"] = ds.Tables[0].Rows[0]["img"].ToString();
                        dr["quantity"] = Request.QueryString["quantity"];
                        dr["mrp"] = ds.Tables[0].Rows[0]["mrp"].ToString();
                        Double mrp = Convert.ToDouble(ds.Tables[0].Rows[0]["mrp"].ToString());
                        int quantity = Convert.ToInt16(Request.QueryString["quantity"].ToString());
                        Double totalprice = mrp * quantity;
                        dr["totalprice"] = totalprice;

                        dt.Rows.Add(dr);
                        GridView1.DataSource = dt;
                        GridView1.DataBind();

                        Session["buyitems"] = dt;
                        GridView1.FooterRow.Cells[5].Text = "Total Amount";
                        GridView1.FooterRow.Cells[6].Text = grandtotal().ToString();
                        Response.Redirect("AddtoCart.aspx");
                    }
                }
                else
                {
                    dt = (DataTable)Session["buyitems"];
                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                    if (GridView1.Rows.Count > 0)
                    {
                        GridView1.FooterRow.Cells[5].Text = "Total Amount";
                        GridView1.FooterRow.Cells[6].Text = grandtotal().ToString();
                        Label5.Text = GridView1.FooterRow.Cells[6].Text = grandtotal().ToString()+" Rs";
                    }
                }
                //  Label2.Text = GridView1.Rows.Count.ToString();
            }
            Label4.Text = DateTime.Now.ToString("yyyy-MM-dd");
            findprderid();
        }

        public Double grandtotal()
        {
            DataTable dt = new DataTable();
            dt = (DataTable)Session["buyitems"];
            int nrow = dt.Rows.Count;
            int i = 0;
            Double gtotal = 0;
            while (i < nrow)
            {
                gtotal = gtotal + Convert.ToDouble(dt.Rows[i]["mrp"].ToString());
                i = i + 1;
            }
            return gtotal;
        }
        public void findprderid()
        {
         
            String orderid;
            orderid = "Order" + DateTime.Now.Hour.ToString() + DateTime.Now.Minute.ToString() + DateTime.Now.Second.ToString() + DateTime.Now.Day.ToString() + DateTime.Now.Month.ToString() + DateTime.Now.Year.ToString();
            Label3.Text=orderid;
        }
        public void saveaddress()
        {
            SqlConnection con = new SqlConnection();
            SqlCommand cmd = new SqlCommand();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            DataTable dt;
            dt = (DataTable)Session["buyitems"];

            for (int i = 0; i <= dt.Rows.Count - 1; i++)
            {

                con.Open();
                cmd = new SqlCommand("insert into orderdetails (orderid,sno,srno,genName,mrp,quantity,dateoforder) values('" + Label3.Text + "'," + dt.Rows[i]["sno"] + "," + dt.Rows[i]["srno"] + ",'" + dt.Rows[i]["genName"] + "'," + dt.Rows[i]["mrp"] + "," + dt.Rows[i]["quantity"] + ",'" + Label4.Text + "')", con);
                cmd.ExecuteNonQuery();
                con.Close();
            }
            saveaddress();
            Response.Redirect("placeorder.aspx");

        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            con.Open();
            try
            {
               
                cmd = new SqlCommand("insert into orderadress values('" + fName.Text + "','" + company.Text + "','" + adress.Text + "','" + city.Text + "'," + Convert.ToInt32(pin.Text) + ",'" + mobile.Text + "','" + mail.Text + "')", con);
                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('You New Adress is Saved..!! Now You Can Place Order Plise Click On Place Order')</script>");
                con.Close();
            }
            catch
            {
                Response.Write("<script>alert('Your Email Adress not Registrat Please Registar First')</script>");
                Response.Redirect("REGESTRATION.aspx");
            }
        }
    }
}