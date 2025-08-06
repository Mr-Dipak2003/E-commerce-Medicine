<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FargotPass.aspx.cs" Inherits="MEDICAL_MANAGEMNT_SYSTEM.FargotPass" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            font-size: large;
            color: rgb(255, 255, 204);
        }
          body {
      margin: 0px;
      padding: 0px;
      background-image: url('background.jpg');
      background-size: cover;
      font-family: sans-serif;
  }
        .auto-style2 {
            font-size: large;
            height: 340px;
            width: 544px;
        }
        .auto-style3 {
            width: 298px;
        }
        .auto-style4 {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%,-50%);
            width: 627px;
            height: 442px;
            padding: 40px 40px;
            box-sizing: border-box;
            color: rgb(255, 218, 15);
        }
        .auto-style5 {
            border-style: none;
            border-color: inherit;
            border-width: medium;
            outline: none;
            font-size: 16px;
            color: rgb(255, 255, 204);
            cursor: pointer;
            background-color: rgb(255,217,9);
            height: 40px;
            width: 120px;
            transition: 1s ease-in-out;
        }
        .auto-style6 {
            color: rgb(255, 255, 204);
        }
        .auto-style7 {
            color: rgb(255, 255, 255);
            font-weight: normal;
        }
        .txtInput{
            height:25px;
            width:180px;
            border-radius:10px;
            border:none;
        }
    </style>
     <link href="Style.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="auto-style4" style="background-color: #66FFFF">
            <h2 class="auto-style7"><strong>Forget Password</strong></h2>
            <table class="auto-style2">
                <tr>
                    <td class="auto-style3">
                        <strong>
                        <asp:Label ID="Label1" runat="server" Text="User Name" CssClass="auto-style1" ForeColor="Black"></asp:Label>
                        </strong>
                    </td>
                    <td>
                        <asp:TextBox CssClass="txtInput" ID="UserName" runat="server" Width="180px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <strong>
                        <asp:Label ID="Label4" runat="server" Text="New New Passwoard" CssClass="auto-style1" ForeColor="Black" ></asp:Label>
                        </strong>
                    </td>
                    <td>
                        <asp:TextBox ID="Pass" CssClass="txtInput" runat="server"  Width="180px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <strong>
                        <asp:Label ID="Label5" runat="server" Text="Confirm New Password" CssClass="auto-style6" ForeColor="Black"></asp:Label>
                        </strong>
                    </td>
                    <td>
                        <asp:TextBox ID="confpass" CssClass="txtInput" runat="server" Width="179px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <strong>
                        <asp:Button ID="Button1" runat="server" Text="SAVE"  CssClass="auto-style5" OnClick="Button1_Click" />
                        </strong><span class="auto-style6"><strong>&nbsp;&nbsp;&nbsp;&nbsp;
                        </strong></span>
                        
                       
                    </td>
                    <td>
                        <asp:Button ID="Button2" runat="server" CssClass="auto-style5" Text="BACK" OnClick="Button2_Click"  />
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
