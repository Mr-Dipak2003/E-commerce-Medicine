<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="updatemedi.aspx.cs" Inherits="MEDICAL_MANAGEMNT_SYSTEM.updatemedi" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     <style type="text/css">
     .auto-style1 {
         margin-top: 40px;
         margin-left: 80px;
         height: 501px;
         width: 210px;
         font-size: 30px;
         float: left;
     }
     .auto-style2 {
         margin-top: 40px;
         position: relative;
         top: -8px;
         left: 20px;
          background: rgb(118, 224, 224, 0.50);
         height: 441px;
         width: 875px;
         font-size: 18px;
         overflow: auto;
         padding:40px;
        
     }
    
         .auto-style3 {
             width: 619px;
             height: 79px;
         }
         .auto-style4 {
             width: 293px;
         }
    
     </style>
    <link href="css/StyleSheetAdmin.css" rel="stylesheet" />
    <link href="css/adfooter.css" rel="stylesheet" />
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
     
    
         <div class="auto-style1">
             <td>
                 <asp:Button ID="Button1" runat="server" Text="Add Medicine" Height="43px" Width="169px" class="btnsubmit" OnClick="Button1_Click" /></td><br/><br/><br/><br/>
             <td>
                 <asp:Button ID="Button2" runat="server" Text="Update Medicine" Height="43px" Width="169px" class="btnsubmit" /> </td><br/><br/><br/><br/>
             <td>
                 <asp:Button ID="Button3" runat="server" Text="Delete Medicine" Height="43px" Width="169px" class="btnsubmit" OnClick="Button3_Click" /></td><br/><br/><br/><br/>
             <td>
                 <asp:Button ID="Button4" runat="server" Text="Block User" Height="43px" Width="169px" class="btnsubmit" OnClick="Button4_Click"/></td><br/><br/><br/><br/>
         </div > 
         


             <div  class="auto-style2">
            <h2>Medicine Details</h2>
                 <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="White" BorderStyle="Ridge" BorderWidth="2px" CellPadding="3" CellSpacing="1" GridLines="None">
                     <FooterStyle BackColor="#C6C3C6" ForeColor="Black" />
                     <HeaderStyle BackColor="#4A3C8C" Font-Bold="True" ForeColor="#E7E7FF" />
                     <PagerStyle BackColor="#C6C3C6" ForeColor="Black" HorizontalAlign="Right" />
                     <RowStyle BackColor="#DEDFDE" ForeColor="Black" />
                     <SelectedRowStyle BackColor="#9471DE" Font-Bold="True" ForeColor="White" />
                     <SortedAscendingCellStyle BackColor="#F1F1F1" />
                     <SortedAscendingHeaderStyle BackColor="#594B9C" />
                     <SortedDescendingCellStyle BackColor="#CAC9C9" />
                     <SortedDescendingHeaderStyle BackColor="#33276A" />
                 </asp:GridView>
                         <table cellpadding="2" class="auto-style3" style="font-size: x-large; font-style: normal">
            <tr>
                <td class="auto-style4">
                    <asp:Label ID="Label5" runat="server" Text="Sr. no"></asp:Label>
                </td>
                <td class="auto-style3">
                    <asp:TextBox ID="sno" runat="server" Placeholder="Enter Sr.No for update medicine" Width="303px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">
                    <asp:Label ID="Label1" runat="server" Text="Medicine Name"></asp:Label>
                </td>
                <td class="auto-style3">
                    <asp:TextBox ID="genericname" runat="server" Width="303px"></asp:TextBox>
                </td>
            </tr>
             <tr>
        <td class="auto-style4">
             <asp:Label ID="Label9" runat="server" Text="Power"></asp:Label>
             </td>
              <td class="auto-style3">
               <asp:TextBox ID="power" Placeholder="IN MG" runat="server" Width="304px"></asp:TextBox>
      </td>
     </tr>
            <tr>
                <td class="auto-style4">
                    <asp:Label ID="Label8" runat="server" Text="MRP"></asp:Label>
                </td>
                <td class="auto-style3">
                    <asp:TextBox ID="mrpp"  Placeholder="Only Numbers" runat="server" Width="303px"></asp:TextBox>
                </td>
            </tr>
           
            <tr>
                <td class="auto-style4">
                    &nbsp;</td>
                <td class="auto-style3">
                    <asp:Button ID="Button5" runat="server" Height="49px" class="btnsubmit" Text="Update" Width="161px" OnClick="Button5_Click" />
                </td>
            </tr>
           
        </table>
       
      </div>

         </div>
        
     
    

  <div class="foot">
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
