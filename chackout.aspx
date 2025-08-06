<%@ Page Title="" Language="C#" MasterPageFile="~/uHome.Master" AutoEventWireup="true" CodeBehind="chackout.aspx.cs" Inherits="MEDICAL_MANAGEMNT_SYSTEM.chackout" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="css/bootstrap.min.css" rel="stylesheet" />
    <link href="css/style.css" rel="stylesheet" />
    <style type="text/css">
        .auto-style1 {
            width: 250px;
        }
        .auto-style2 {
            width: 123px;
        }
        .auto-style3 {
            width: 60%;
           
            margin-left: 0px;
        }
        .auto-style4 {
            width: 40%;
              margin-right: 0px;
        }
         .flat-round {
             width:270px;
              margin-left:60px;         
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
<div class="container-fluid py-5">
            <div class="container py-5">
                <h1 class="mb-4">Billing details</h1>
                <form action="#">
                    <div class="row g-5">
                        <div class="auto-style4">
                            <div class="row">
                                
                                        <label class="form-label my-3">Full Name<sup>* </sup></label>
                                       
                                <asp:TextBox ID="fName" class="form-control" runat="server"></asp:TextBox>
                               
                                <label class="form-label my-3">
                                Company Name<sup>* </sup></label>
                              
                                <asp:TextBox ID="company" class="form-control" runat="server"></asp:TextBox>
                            </div>
                            <div class="form-item">
                                <label class="form-label my-3">Address <sup>*</sup></label>
                       
                                <asp:TextBox ID="adress" placeholder="House Number Street Name" class="form-control" runat="server"></asp:TextBox>
                            </div>
                            <div class="form-item">
                                <label class="form-label my-3">Town/City<sup>*</sup></label>
                               
                                <asp:TextBox ID="city" class="form-control" runat="server"></asp:TextBox>
                            </div>
                           
                            <div class="form-item">
                                <label class="form-label my-3">Postcode/Zip<sup>*</sup></label>
                               
                                <asp:TextBox ID="pin" class="form-control" runat="server"></asp:TextBox>
                            </div>
                            <div class="form-item">
                                <label class="form-label my-3">Mobile<sup>*</sup></label>
                             
                                <asp:TextBox ID="mobile" class="form-control" runat="server"></asp:TextBox>
                            </div>
                            <div class="form-item">
                                <label class="form-label my-3">Email Address<sup>*</sup></label>
                                
                                <asp:TextBox ID="mail" class="form-control" runat="server"></asp:TextBox>
                            </div>
                            <asp:Button ID="Button2" CssClass="flat-round" runat="server" Text="Delivery Order This Adress" OnClick="Button2_Click" />
                         
                        </div>
                        <div class="auto-style3">
                            <div class="table-responsive">
                                <div style="margin-bottom:0px;">
                                    <table class="auto-style1">
                                        <tr>
                                            <td class="auto-style2">
                                                <asp:Label ID="Label1" runat="server" Text="Order ID"></asp:Label>
                                            </td>
                                            <td>
                                                <asp:Label ID="Label3" runat="server" Text="Label"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="auto-style2">
                                                <asp:Label ID="Label2" runat="server" Text="Order Date"></asp:Label>
                                            </td>
                                            <td>
                                                <asp:Label ID="Label4" runat="server" Text="Label"></asp:Label>
                                            </td>
                                        </tr>
                                    </table>

                                    <br />
                                    <asp:GridView ID="GridView1" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None" AutoGenerateColumns="False" Height="38px" ShowFooter="True" Width="287px">
                                        <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                                        <Columns>
                                            <asp:BoundField DataField="sno" HeaderText="S.No" />
                                            <asp:BoundField DataField="srno" HeaderText="Product ID" />
                                            <asp:BoundField DataField="genName" HeaderText="Product Name" />
                                            <asp:ImageField DataImageUrlField="img" HeaderText="product">
                                            </asp:ImageField>
                                            <asp:BoundField DataField="mrp" HeaderText="Price" />
                                            <asp:BoundField DataField="quantity" HeaderText="Quantity" />
                                            <asp:BoundField DataField="totalprice" HeaderText="Total Price" />
                                        </Columns>
                                        <EditRowStyle BackColor="#999999" />
                                        <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                                        <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" Height="45px" />
                                        <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                                        <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                        <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                        <SortedAscendingCellStyle BackColor="#E9E7E2" />
                                        <SortedAscendingHeaderStyle BackColor="#506C8C" />
                                        <SortedDescendingCellStyle BackColor="#FFFDF8" />
                                        <SortedDescendingHeaderStyle BackColor="#6F8DAE" />
                                    </asp:GridView>

                                </div>
                                <table class="table">
                         
                                    <tbody>
                                      
                                     
                                        <tr>
                                            <th scope="row">
                                            </th>
                                            <td class="py-5">
                                                <p class="mb-0 text-dark py-4">Shipping</p>
                                            </td>
                                            <td colspan="3" class="py-5">
                                                <div class="form-check text-start">
                                                    <input type="checkbox" class="form-check-input bg-primary border-0" id="Shipping-1" name="Shipping-1" value="Shipping">
                                                    <label class="form-check-label" for="Shipping-1">Free Shipping</label>
                                                </div>
                                               
                                               
                                            </td>
                                        </tr>
                                        <tr>
                                            <th scope="row">
                                            </th>
                                            <td class="py-5">
                                                <p class="mb-0 text-dark text-uppercase py-3">TOTAL PRICE</p>
                                            </td>
                                            <td class="py-5"></td>
                                            <td class="py-5"></td>
                                            <td class="py-5">
                                                <div class="py-3 border-bottom border-top">
                                                    <p class="mb-0 text-dark"> <asp:Label ID="Label5" runat="server" Text="____"></asp:Label> </p>
                                                </div>
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                            <div class="row g-4 text-center align-items-center justify-content-center border-bottom py-3">
                                <div class="col-12">
                                    <div class="form-check text-start my-3">
                                        <input type="checkbox" class="form-check-input bg-primary border-0" id="Transfer-1" name="Transfer" value="Transfer">
                                        <label class="form-check-label" for="Transfer-1">Direct Bank Transfer</label>
                                    </div>
                                    <p class="text-start text-dark">Make your payment directly into our bank account. Please use your Order ID as the payment reference. Your order will not be shipped until the funds have cleared in our account.</p>
                                </div>
                            </div>
                            <div class="row g-4 text-center align-items-center justify-content-center border-bottom py-3">
                                <div class="col-12">
                                    <div class="form-check text-start my-3">
                                        <input type="checkbox" class="form-check-input bg-primary border-0" id="Payments-1" name="Payments" value="Payments">
                                        <label class="form-check-label" for="Payments-1">Check Payments</label>
                                    </div>
                                </div>
                            </div>
                            <div class="row g-4 text-center align-items-center justify-content-center border-bottom py-3">
                                <div class="col-12">
                                    <div class="form-check text-start my-3">
                                        <input type="checkbox" class="form-check-input bg-primary border-0" id="Delivery-1" name="Delivery" value="Delivery">
                                        <label class="form-check-label" for="Delivery-1">Cash On Delivery</label>
                                    </div>
                                </div>
                            </div>
                            <div class="row g-4 text-center align-items-center justify-content-center border-bottom py-3">
                                <div class="col-12">
                                    <div class="form-check text-start my-3">
                                        <input type="checkbox" class="form-check-input bg-primary border-0" id="Paypal-1" name="Paypal" value="Paypal">
                                        <label class="form-check-label" for="Paypal-1">Paypal</label>
                                    </div>
                                </div>
                            </div>
                            <div class="row g-4 text-center align-items-center justify-content-center pt-4">
                               <%-- <button type="button" class="btn border-secondary py-3 px-4 text-uppercase w-100 text-primary">Place Order</button>--%>
                                <asp:Button ID="Button1" class="btn border-secondary py-3 px-4 text-uppercase w-100 text-primary" runat="server" Text="Place Order" OnClick="Button1_Click" />
                            </div>
                        </div>
                    </div>
                </form>
            </div>
        </div>
</asp:Content>
