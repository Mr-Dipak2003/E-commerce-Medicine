
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LOGIN.aspx.cs" Inherits="MEDICAL_MANAGEMNT_SYSTEM.LOGIN" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login</title>
    <link href="Style.css" rel="stylesheet" />
    <style>
  ::placeholder {
    color: rgb(255, 255, 255);
}
        </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="lbox">
           
            <h4><b>MEDICAL MANAGEMENT SYSTEM</b></h4>
                <asp:Label Text="Username" CssClass="lblemail" runat="server" />
                <asp:TextBox CssClass="txtemail" runat="server" Placeholder="Enter email" ID="txtUserID" />
                <asp:Label Text="Password" CssClass="lblpass" runat="server" />
                <asp:TextBox CssClass="txtpass" runat="server" Placeholder="********" ID="txtPass" TextMode="Password" />
           <!-- <input type="password"  ID="Password1" Class="txtpass" runat="server"  Placeholder="********" /> -->
                <asp:Button Text="Sign In" CssClass="btnsubmit" runat="server" OnClick="Unnamed5_Click" PostBackUrl="~/LOGIN.aspx" />
                <asp:LinkButton Text="Forget Password" CssClass="btnforget" runat="server" OnClick="Unnamed4_Click" /><br /> <br />
                 <span  Class="lblemail">Not a Member?</span><asp:LinkButton ID="LinkButton1" runat="server" CssClass="btnforget" OnClick="LinkButton1_Click" Style="color:orangered;">Sign UP</asp:LinkButton>

        </div>
    </form>
</body>
</html>
