<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="customerli.aspx.cs" Inherits="MEDICAL_MANAGEMNT_SYSTEM.customerli" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="css/adfooter.css" rel="stylesheet" />
    <link href="css/StyleSheetAdmin.css" rel="stylesheet" />
    <style type="text/css">
        
        .auto-style1 {
            margin-top: 40px;
            position: relative;
            top: 0px;
            left: 67px;
            background: rgb(118, 224, 224, 0.50);
            height: 400px;
            width: 753px;
            font-size: 18px;
            overflow: auto;
            padding:20px;
            padding-left:40px;
        }

        
         .auto-style2{
            margin-top: 40px;
            margin-left: 80px;
            height: 400px;
            width: 210px;
            font-size: 30px;
            float:left;
   
}
        }
        
    </style>
</head>
<body>
    <form id="form1" runat="server">
         <div>
     <div class="box">
         <h3>MEDICAL MANAGEMENT SYSTEM</h3>
         
     </div>   
      <div class="addmenu">
           <a href="addmin.aspx">Home</a>
          <a href="productos.aspx">Products</a>

          <a href="about.aspx">About</a>
          <a href="customerli.aspx">Customers</a>
  </div>
    
            <div class="search-container">
   
     
             <asp:TextBox ID="search" placeholder="Search..." runat="server"></asp:TextBox>
               <button type="submit" text="save">
          
                   <asp:ImageButton ID="ImageButton1" runat="server" Height="20px" ImageUrl="~/images/searchicon.png" OnClick="ImageButton1_Click" />
               </button>
 
         </div>
     
    
         <div class="auto-style2">
             <td>
                 <asp:Button ID="Button1" runat="server" Text="Add Medicine" Height="43px" Width="169px" class="btnsubmit" OnClick="Button1_Click" /></td><br/><br/><br/>
             <td>
                 <asp:Button ID="Button2" runat="server" Text="Update Medicine" Height="43px" Width="169px" class="btnsubmit" OnClick="Button2_Click" /> </td><br/><br/><br/>
             <td>
                 <asp:Button ID="Button3" runat="server" Text="Delete Medicine" Height="43px" Width="169px" class="btnsubmit" OnClick="Button3_Click" /></td><br/><br/><br/>
             <td>
                 <asp:Button ID="Button4" runat="server" Text="Block User" Height="43px" Width="169px" class="btnsubmit" OnClick="Button4_Click"/></td><br/><br/><br/>
         </div>   
         <div class="auto-style1">
             <b Style="margin-left:38%;color:orangered; font-size:20px;">My User List </b><br />
             <asp:GridView ID="GridView2" runat="server" BackColor="White" BorderColor="White" BorderStyle="Ridge" BorderWidth="2px" CellPadding="3" CellSpacing="1" GridLines="None">
                 <FooterStyle BackColor="#C6C3C6" ForeColor="Black" />
                 <HeaderStyle BackColor="#4A3C8C" Font-Bold="True" ForeColor="#E7E7FF" />
                 <PagerStyle BackColor="#C6C3C6" ForeColor="Black" HorizontalAlign="Right" />
                 <RowStyle BackColor="#DEDFDE" ForeColor="Black" />
                 <SelectedRowStyle BackColor="#9471DE" Font-Bold="True" ForeColor="White" />
                 <SortedAscendingCellStyle BackColor="#F1F1F1" />
                 <SortedAscendingHeaderStyle BackColor="#594B9C" />
                 <SortedDescendingCellStyle BackColor="#CAC9C9" />
                 <SortedDescendingHeaderStyle BackColor="#33276A" />
             </asp:GridView><br />
             &nbsp;<asp:GridView ID="GridView1" runat="server" BackColor="#DEBA84" BorderColor="#DEBA84" BorderStyle="None" BorderWidth="1px" CellPadding="3" CellSpacing="2">
                 <FooterStyle BackColor="#F7DFB5" ForeColor="#8C4510" />
                 <HeaderStyle BackColor="#A55129" Font-Bold="True" ForeColor="White" />
                 <PagerStyle ForeColor="#8C4510" HorizontalAlign="Center" />
                 <RowStyle BackColor="#FFF7E7" ForeColor="#8C4510" />
                 <SelectedRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="White" />
                 <SortedAscendingCellStyle BackColor="#FFF1D4" />
                 <SortedAscendingHeaderStyle BackColor="#B95C30" />
                 <SortedDescendingCellStyle BackColor="#F1E5CE" />
                 <SortedDescendingHeaderStyle BackColor="#93451F" />
             </asp:GridView>
            
         </div>
     
    
 </div>
  <div class="foot" height="230px">
         <div class="footerpart">
     <h3  style="text-decoration:underline;">About Us</h3>
     <p >
         You can order any medicine from us and we will try our best to deliver it to you within 2 hours
         Help us in this.</p>
     
 </div>
         <div class="footerpart">
         
             <h3 >Quick Links</h3>
             <a href="UserHome.aspx">Home </a><br />
             <a href="uAbout.aspx">About </a><br/>
             <a href="uContact.aspx">Contact </a><br/>
             <a href="cart.aspx">Cart</a><br/>
             <a href="chackout.aspx">Chackout</a><br/>
             <a href="shop.aspx">Shop</a><br/>
    
         </div>
         <div class="footerpart">
     
             <h3 >Contact</h3>
             <p>Address:Kolhapur,Karvir</p>
             <p>Email: dipakshelake@gmail.com</p>
             <p>Phone: +9176 6673 xxxx</p>
 
         </div>
         <div class="footerpart">
     
             <h4 class="text-light mb-3">Payment Accepted</h4>
             <img src="img/payment.png" class="img-fluid" alt="">
         </div>
 
 </div>
    </form>
</body>
</html>
