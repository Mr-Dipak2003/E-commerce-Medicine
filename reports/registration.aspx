<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="registration.aspx.cs" Inherits="MEDICAL_MANAGEMNT_SYSTEM.reports.registration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
        <style type="text/css">
    .auto-style1 {
        margin-left: 60px;
    }

    .flat-round {
        background-color: #3498db;
        color: #fff;
        padding: 10px 20px;
        border: none;
        border-radius: 5px;
        margin-top: 40px;
        cursor: pointer;
    }

        .flat-round:hover {
            background-color: #2980b9;
        }

        .flat-round:active {
            background-color: #2471a3;
        }

    .btnsubmit:hover {
        background-color: rgba(255,217,9);
    }
</style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="auto-style1">
             <asp:Button ID="Button1" class="flat-round" runat="server" Text="Load Report" Height="35px"  Width="113px" OnClick="Button1_Click" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;
     
             <asp:TextBox ID="TextBox3" Style="border-bottom:solid" runat="server" Placeholder="Search By User Id..." Width="182px" BorderStyle="None"></asp:TextBox>
     <asp:ImageButton ID="ImageButton2" runat="server" Height="20px" ImageUrl="~/images/searchicon.png"  Width="20px" OnClick="ImageButton2_Click" />
     <br />
     <br />
            <div class="auto-style2">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3" CellSpacing="10">
                    <Columns>
                        <asp:BoundField DataField="ShopID" HeaderText="Shop ID" />
                        <asp:BoundField DataField="FirstNm" HeaderText="First Name" />
                        <asp:BoundField DataField="LastNm" HeaderText="Last Name" />
                        <asp:BoundField DataField="ShopNm" HeaderText="Shop Name" />
                        <asp:BoundField DataField="Addres" HeaderText="Address" />
                        <asp:BoundField DataField="stat" HeaderText="State" />
                        <asp:BoundField DataField="city" HeaderText="City" />
                        <asp:BoundField DataField="tal" HeaderText="Tal" />
                        <asp:BoundField DataField="pin" HeaderText="Pin Code" />
                        <asp:BoundField DataField="mobail" HeaderText="Mobaile" />
                        <asp:BoundField DataField="mail" HeaderText="Email" />
                        <asp:BoundField DataField="pass" HeaderText="Password" />
                    </Columns>
                    <FooterStyle BackColor="White" ForeColor="#000066" />
                    <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
                    <RowStyle ForeColor="#000066" />
                    <SelectedRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
                    <SortedAscendingCellStyle BackColor="#F1F1F1" />
                    <SortedAscendingHeaderStyle BackColor="#007DBB" />
                    <SortedDescendingCellStyle BackColor="#CAC9C9" />
                    <SortedDescendingHeaderStyle BackColor="#00547E" />
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>
