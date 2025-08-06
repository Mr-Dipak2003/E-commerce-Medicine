<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="addmin.aspx.cs" Inherits="MEDICAL_MANAGEMNT_SYSTEM.addmin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="css/StyleSheetAdmin.css" rel="stylesheet" />
    <link href="css/adfooter.css" rel="stylesheet" />
    <style type="text/css">
    .flat-round {
                   background-color: #3498db;
                   color: #fff;
                   padding: 10px 20px;
                   border: none;
                   border-radius: 5px;
                   margin-top:40px;
                   cursor: pointer;
                 }

    .flat-round:hover {
                   background-color: #2980b9;
                 }

    .flat-round:active {
                   background-color: #2471a3;
                 }
    .auto-style2 {
        margin-top: 40px;
        position: relative;
        top: -8px;
        left: 20px;
       
       background: rgb(118, 224, 224, 0.50);
        
        height: 641px;
        width: 875px;
        font-size: 18px;
        overflow: auto;
        padding:40px;
        text-align:center;
        }
        .auto-style4 {
            margin-top: 40px;
            margin-left: 80px;
            height: 404px;
            width: 210px;
            font-size: 30px;
             float: left;
        }
        .auto-style5 {
            border-style:none;
            height:30px;
           border-radius:7px;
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
               <a href="LOGIN.aspx" class="nav-item nav-link"><span style="color:red; ">Exit<img height="20px" src="images/logOut.jpg" /></span></a>
            </div>
           
                   <div class="search-container">
   
     
                     <asp:TextBox ID="search" placeholder="Search..." runat="server"></asp:TextBox>
                       <button type="submit" text="save">
          
                           <asp:ImageButton ID="ImageButton1" runat="server" Height="20px" ImageUrl="~/images/searchicon.png" OnClick="ImageButton1_Click" />
                       </button>
 
                 </div>
            
           
                <div class="auto-style4">
                    <td>
                        <asp:Button ID="Button1" runat="server" Text="Add Medicine" Height="43px" Width="169px" class="btnsubmit" OnClick="Button1_Click" /></td><br/><br/><br/>
                    <td>
                        <asp:Button ID="Button2" runat="server" Text="Update Medicine" Height="43px" Width="169px" class="btnsubmit" OnClick="Button2_Click" /> </td><br/><br/><br/>
                    <td>
                        <asp:Button ID="Button3" runat="server" Text="Delete Medicine" Height="43px" Width="169px" class="btnsubmit" OnClick="Button3_Click" /></td><br/><br/><br/>
                    <td>
                        <asp:Button ID="Button4" runat="server" Text="Block User" Height="43px" Width="169px" class="btnsubmit" OnClick="Button4_Click"/></td><br/><br/><br/>
                </div>   

    <div  class="auto-style2">
        <div height="300px">
           
            <br />
            <b style="color:rgb(65, 0, 255);font-size:20px;">MODIFY  QUANTITY OF PRODUCT</b>
            <br />
            <br />
            <asp:Label ID="Label2" runat="server" Text="Enter Id Of Product"></asp:Label>
&nbsp;
            <asp:TextBox ID="TextBox2" runat="server" CssClass="auto-style5" Width="140px" TextMode="Number"></asp:TextBox>
&nbsp;&nbsp;
            <asp:Label ID="Label3" runat="server" Text="Replace Quantity"></asp:Label>
&nbsp;
            <asp:TextBox ID="TextBox3" runat="server"  CssClass="auto-style5"  Width="140px" TextMode="Number" ></asp:TextBox>
            <br />
            <asp:Button ID="Button5" Class="flat-round" runat="server" Text="Update Quantity" OnClick="Button5_Click" />
            <br />
            <br />
            <div style="width:870px">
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
                </asp:GridView>
            </div>
             <br />
             <br />
           
        </div>
            
                    <asp:GridView ID="GridView1" class="backcolor" runat="server" AutoGenerateColumns="False" DataKeyNames="srno" DataSourceID="SqlDataSource1" Height="280px" Width="799px"  BorderColor="#999999" BorderStyle="None" BorderWidth="1px" CellPadding="3" GridLines="Vertical">
                <AlternatingRowStyle BackColor="#DCDCDC" />
                <Columns>
                    <asp:BoundField DataField="srno" HeaderText="ID" ReadOnly="True" SortExpression="srno" />
                    <asp:BoundField DataField="genName" HeaderText="PRO Name" SortExpression="genName" />
                    <asp:BoundField DataField="brandnm" HeaderText="Brand" SortExpression="brandnm" />
                    <asp:BoundField DataField="drugcls" HeaderText="Drug" SortExpression="drugcls" />
                    <asp:BoundField DataField="uses" HeaderText="uses" SortExpression="uses" />
                    <asp:BoundField DataField="warning" HeaderText="warning" SortExpression="warning" />
                    <asp:BoundField DataField="sidefect" HeaderText="sidefect" SortExpression="sidefect" />
                    <asp:BoundField DataField="powr" HeaderText="powr" SortExpression="powr" />
                    <asp:BoundField DataField="quantity" HeaderText="Quantity" />
                    <asp:BoundField DataField="mrp" HeaderText="mrp" SortExpression="mrp" />
                    <asp:TemplateField HeaderText="img" SortExpression="img">
                        <EditItemTemplate>
                            <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("img") %>'></asp:TextBox>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:Image ID="Image1" runat="server" Height="100px" ImageUrl='<%# Eval("img") %>' Width="150px" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <FooterStyle BackColor="#CCCCCC" ForeColor="Black" />
                <HeaderStyle BackColor="#000084" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
                <RowStyle BackColor="#EEEEEE" ForeColor="Black" />
                <SelectedRowStyle BackColor="#008A8C" Font-Bold="True" ForeColor="White" />
                <SortedAscendingCellStyle BackColor="#F1F1F1" />
                <SortedAscendingHeaderStyle BackColor="#0000A9" />
                <SortedDescendingCellStyle BackColor="#CAC9C9" />
                <SortedDescendingHeaderStyle BackColor="#000065" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:MedicalManagementDBConnectionString %>" SelectCommand="SELECT * FROM [medicins] ORDER BY [srno]"></asp:SqlDataSource>
     
        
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
            
            <h3 >Payment Accepted</h3>
            <img src="img/payment.png" class="img-fluid" alt="">
        </div>
        
        </div>
       
    </form>
</body>
</html>
