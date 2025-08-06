<%@ Page Title="" Language="C#" MasterPageFile="~/uHome.Master" AutoEventWireup="true" CodeBehind="AddtoCart.aspx.cs" Inherits="MEDICAL_MANAGEMNT_SYSTEM.AddtoCart" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="css/style.css" rel="stylesheet" />
    <link href="css/bootstrap.min.css" rel="stylesheet" />
    <style type="text/css">
        .auto-style1 {
            margin-left:40px;
            height:auto;
            margin-top:150px;
        }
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
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

         <div class="auto-style1">
     <asp:Label ID="Label1" runat="server" Text="Label">You have product </asp:Label><asp:Label ID="Label2" runat="server" Font-Bold="True" ForeColor="#FF3300"></asp:Label>
 &nbsp; in Your cart&nbsp;
     <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/shoping.aspx">Continue Shoping</asp:HyperLink>
     <br />
     <br />
     <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4" ForeColor="#333333" GridLines="None" ShowFooter="True" Height="378px"  Width="1094px" OnRowDeleting="GridView1_RowDeleting">
         <AlternatingRowStyle BackColor="White" />
         <Columns>
             <asp:BoundField DataField="sno" HeaderText="S.No">
             <ItemStyle HorizontalAlign="Center" />
             </asp:BoundField>
             <asp:BoundField DataField="srno" HeaderText="Product ID">
             <ItemStyle HorizontalAlign="Center" />
             </asp:BoundField>
             <asp:ImageField DataImageUrlField="img" HeaderText="Product Image">
                 <ItemStyle HorizontalAlign="Center" />
             </asp:ImageField>
             <asp:BoundField DataField="genName" HeaderText="Product Name">
             <ItemStyle HorizontalAlign="Center" />
             </asp:BoundField>
             <asp:BoundField DataField="mrp" HeaderText="Price">
             <ItemStyle HorizontalAlign="Center" />
             </asp:BoundField>
             <asp:BoundField DataField="quantity" HeaderText="Quantity">
             <ItemStyle HorizontalAlign="Center" />
             </asp:BoundField>
             <asp:BoundField DataField="totalprice" HeaderText="Total Price">
             <ItemStyle HorizontalAlign="Center" />
             </asp:BoundField>
             <asp:CommandField DeleteText="Remove" ShowDeleteButton="True" >
             <ItemStyle ForeColor="Red" />
             </asp:CommandField>
             <asp:TemplateField HeaderText="View">
                
            <ItemTemplate>
                <asp:Button ID="viewmedidcin" BorderStyle="None" BackColor="#FFFBD6" runat="server" ForeColor="#00CC00" Text="view"  />
            </ItemTemplate>
                
        </asp:TemplateField>
         </Columns>
         <FooterStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
         <HeaderStyle BackColor="#990000" Font-Bold="True" Height="50px" ForeColor="White" />
         <PagerStyle BackColor="#FFCC66" ForeColor="#333333" HorizontalAlign="Center" />
         <RowStyle BackColor="#FFFBD6" ForeColor="#333333" />
         <SelectedRowStyle BackColor="#FFCC66" ForeColor="Navy" Font-Bold="True" />
         <SortedAscendingCellStyle BackColor="#FDF5AC" />
         <SortedAscendingHeaderStyle BackColor="#4D0000" />
         <SortedDescendingCellStyle BackColor="#FCF6C0" />
         <SortedDescendingHeaderStyle BackColor="#820000" />
     </asp:GridView>
 </div>
    <div style="text-align:center;">
        <asp:Button ID="Button1" CssClass="flat-round" runat="server" Text="CONFIRM ORDER"  OnClick="Button1_Click" Width="40%" />
    </div>
   
</asp:Content>
