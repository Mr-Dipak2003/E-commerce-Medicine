<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="REGESTRATION.aspx.cs" Inherits="MEDICAL_MANAGEMNT_SYSTEM._1aaaaaademo" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    
    <link href="css/style.css" rel="stylesheet" />
    <link href="css/bootstrap.min.css" rel="stylesheet" />
    <style type="text/css">
        .auto-style1 {
            margin-top:80px;
            margin-bottom:80px;
            border-style: none;
            border-color: inherit;
            border-width: medium;
            outline: none;
            font-size: 16px;
            color: #fff;
            cursor: pointer;
            
            background-color: rgb(0, 255, 33);
            border-radius: 10px;
        }
    </style>

</head>
<body>
   
 
    <form id="form1" runat="server">
        <div style="align-content:center; width:100%;">
            <h2 style="text-align:center;margin-top:50px;color:chartreuse"><b>USER REGISTRATION</b></h2>
            <div class="col-md-12 col-lg-6 col-xl-7" style="margin-left:20%;">
                 <div class="form-item">
                              <label class="form-label my-3">Shop Id<sup style="color:red;">*</sup></label>
                              <asp:TextBox ID="ShopID" class="form-control" runat="server"></asp:TextBox>
                          </div>
                            <div class="row">
                                <div class="col-md-12 col-lg-6">
                                    <div class="form-item w-100">
                                        <label class="form-label my-3">First Name<sup style="color:red;">*</sup></label>
                                        
                                        <asp:TextBox class="form-control" ID="firstname" runat="server"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-12 col-lg-6">
                                    <div class="form-item w-100">
                                        <label class="form-label my-3">Last Name<sup style="color:red;">*</sup></label>
                                       
                                        <asp:TextBox class="form-control" ID="lastname" runat="server"></asp:TextBox>
                                    </div>
                                </div>
                            </div>
                            <div class="form-item">
                                <label class="form-label my-3">Shop Name<sup style="color:red;">*</sup></label>
                               
                                <asp:TextBox ID="ShopName" runat="server" class="form-control" ></asp:TextBox>
                            </div>
                            <div class="form-item">
                                <label class="form-label my-3">Address <sup style="color:red;">*</sup></label>
                                
                                <asp:TextBox ID="AddressN" runat="server" class="form-control" placeholder="House Number Street Name" TextMode="MultiLine"></asp:TextBox>
                            </div>
                         <div class="row">
                             <div class="col-md-12 col-lg-6">
                                 <div class="form-item w-100">
                                     <label class="form-label my-3">City<sup style="color:red;">*</sup></label>
                                    
                                     <asp:TextBox ID="ADDcity" runat="server" class="form-control"></asp:TextBox>
                                 </div>
                             </div>
                             <div class="col-md-12 col-lg-6">
                                 <div class="form-item w-100">
                                     <label class="form-label my-3">State<sup style="color:red;">*</sup></label>
                                     <asp:TextBox ID="ADDstate" runat="server" class="form-control"></asp:TextBox>

                                 </div>
                             </div>
                         </div>
                         
                            <div class="row">
                             <div class="col-md-12 col-lg-6">
                                 <div class="form-item w-100">
                                     <label class="form-label my-3">Tal<sup style="color:red;">*</sup></label>
                                     
                                     <asp:TextBox ID="ADDtal" runat="server" class="form-control"></asp:TextBox>
                                 </div>
                             </div>
                             <div class="col-md-12 col-lg-6">
                                 <div class="form-item w-100">
                                     <label class="form-label my-3">Postal code<sup style="color:red;">*</sup></label>
                                     <asp:TextBox ID="ADDpostalcode" runat="server" class="form-control" TextMode="Number"></asp:TextBox>

                                 </div>
                             </div>
                         </div>
                            <div class="form-item">
                                <label class="form-label my-3">Mobile<sup style="color:red;">*</sup></label>
                                <asp:TextBox ID="MobileNo" runat="server" class="form-control" TextMode="Phone"></asp:TextBox>
                               
                            </div>
                            <div class="form-item">
                                <label class="form-label my-3">Email Address<sup style="color:red;">*</sup></label>
                                
                                <asp:TextBox ID="EmailID" class="form-control" runat="server" TextMode="Email"></asp:TextBox>
                            </div>
                            
                           <div class="row">
                            <div class="col-md-12 col-lg-6">
                                <div class="form-item w-100">
                                    <label class="form-label my-3">Set Password<sup style="color:red;">*</sup></label>
            
                                    <asp:TextBox ID="SetPassword" runat="server" class="form-control" TextMode="Password"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-12 col-lg-6">
                                <div class="form-item w-100">
                                    <label class="form-label my-3">Confarm Password<sup style="color:red;">*</sup></label>
                                    <asp:TextBox ID="ConformPassword" runat="server" class="form-control" TextMode="Password"></asp:TextBox>

                                </div>
                            </div>
                        </div>
                           &nbsp;<asp:Button ID="Button2" runat="server" CssClass="auto-style1" Text="BACK" Width="250px" Height="50px" OnClick="Button2_Click" />
                           &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                           &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                           &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;

                        <asp:Button ID="Button1" runat="server" CssClass="auto-style1" Text="SUBMIT" Width="250px" Height="50px" OnClick="Button1_Click" OnClientClick="valid();" />
                        </div>
        </div>
    </form>
</body>
</html>
