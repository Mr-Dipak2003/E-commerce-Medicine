<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="medicinReport.aspx.cs" Inherits="MEDICAL_MANAGEMNT_SYSTEM.reports.medicinReport" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            margin-left: 60px;
        }

        .auto-style2 {
            text-align: center;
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
            <asp:Button ID="Button1" class="flat-round" runat="server" Text="Load Report" Height="35px" OnClick="Button1_Click" Width="113px" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:TextBox ID="TextBox1" runat="server" TextMode="Date"></asp:TextBox>
            &nbsp;&nbsp; To&nbsp;
            <asp:TextBox ID="TextBox2" runat="server" TextMode="Date"></asp:TextBox>
            &nbsp;&nbsp;
            <asp:ImageButton ID="ImageButton1" runat="server" Height="20px" ImageUrl="~/images/searchicon.png" OnClick="ImageButton1_Click" Width="20px" />
            &nbsp;&nbsp;&nbsp;
            &nbsp;&nbsp;
            <br />
            <br />
            <div class="auto-style2">
                <h2>Medicine Stock Report</h2>
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"    Width="90%" Height="54px">
                    <Columns>
                        <asp:BoundField DataField="AddDate" HeaderText="Add Date" />
                        <asp:BoundField DataField="genName" HeaderText="Medicin Name" />
                        <asp:BoundField DataField="brandnm" HeaderText="Brand Name" />
                        <asp:BoundField DataField="drugcls" HeaderText="Drug Class" />
                        <asp:BoundField DataField="uses" HeaderText="Uses" />
                        <asp:BoundField DataField="warning" HeaderText="Worning" />
                        <asp:BoundField DataField="MFRDate" HeaderText="Manufacture" />
                        <asp:BoundField DataField="EXPDate" HeaderText="Expiry " />
                        <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                        <asp:BoundField DataField="powr" HeaderText="Power" />
                        <asp:BoundField DataField="mrp" HeaderText="M.R.P." />
                        <asp:BoundField DataField="img" HeaderText="Image" />
                    </Columns>
                    <HeaderStyle BorderStyle="None" Font-Names="Arial Black" Height="50px" BackColor="#FF6600" />
                    <RowStyle Height="90px" />
                </asp:GridView>
            </div>
        </div>

    </form>
</body>
</html>
