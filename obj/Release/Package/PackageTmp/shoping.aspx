<%@ Page Title="" Language="C#" MasterPageFile="~/uHome.Master" AutoEventWireup="true" CodeBehind="shoping.aspx.cs" Inherits="MEDICAL_MANAGEMNT_SYSTEM.shoping" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="css/bootstrap.min.css" rel="stylesheet" />
    <link href="css/style.css" rel="stylesheet" />
    <style>
        .search-container {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 100%;
            margin-top: 20px;
        }

            .search-container button {
                position: absolute;
                top: 32.5%;
                right: 115px;
                transform: translateY(-50%);
                background-color: transparent;
                border: solid 1px orange;
                border-radius: 10px;
                padding: 10px;
                height: 40px;
                cursor: pointer;
            }

            .search-container img {
                width: 20px;
                height: 20px;
            }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid meidicin py-5">
        <div class="container py-5">
            <h1 class="mb-4">Fresh fruits shop</h1>
            <div class="row g-4">
                <div class="col-lg-12">
                    <%-- <div class="row g-4">
                         <div class="col-xl-3">
                             <div class="input-group w-100 mx-auto d-flex">
                                 <input type="search" class="form-control p-3" placeholder="keywords" aria-describedby="search-icon-1">
                                 <span id="search-icon-1" class="input-group-text p-3"><i class="fa fa-search"></i></span>
                             </div>
                         </div>
                         <div class="col-6"></div>
                        
                     </div>--%>
                    <div class="row g-4">
                        <%-- <div class="col-lg-3">
                             <div class="row g-4">
                                 <div class="col-lg-12">
                                     <div class="mb-3">
                                         <h4>Categories</h4>
                                         <ul class="list-unstyled meidicin-categorie">
                                             <li>
                                                 <div class="d-flex justify-content-between meidicin-type">
                                                     <a href="#"><i class="fas fa-apple-alt me-2"></i>Drug therapy</a>
                                                     <span>(3)</span>
                                                 </div>
                                             </li>
                                             <li>
                                                 <div class="d-flex justify-content-between meidicin-type">
                                                     <a href="#"><i class="fas fa-apple-alt me-2"></i>Capsules</a>
                                                     <span>(5)</span>
                                                 </div>
                                             </li>
                                             <li>
                                                 <div class="d-flex justify-content-between meidicin-type">
                                                     <a href="#"><i class="fas fa-apple-alt me-2"></i>Topical medicines</a>
                                                     <span>(2)</span>
                                                 </div>
                                             </li>
                                             <li>
                                                 <div class="d-flex justify-content-between meidicin-type">
                                                     <a href="#"><i class="fas fa-apple-alt me-2"></i>Drops</a>
                                                     <span>(8)</span>
                                                 </div>
                                             </li>
                                             <li>
                                                 <div class="d-flex justify-content-between meidicin-type">
                                                     <a href="#"><i class="fas fa-apple-alt me-2"></i>Injections</a>
                                                     <span>(5)</span>
                                                 </div>
                                             </li>
                                         </ul>
                                     </div>
                                 </div>--%>
                        <div class="col-lg-12">
                            <div class="search-container">
                                <input type="search" class="form-control p-3" style="height: 40px;" placeholder="Search...." aria-describedby="search-icon-1">
                                <button type="submit" text="save">

                                    <asp:ImageButton ID="ImageButton1" runat="server" Height="20px" ImageUrl="~/images/searchicon.png" />
                                </button>
                            </div>
                            <br />
                            <div class="mb-3">
                                <h4 class="mb-2">Price</h4>
                                <input type="range" class="form-range w-100" id="rangeInput" name="rangeInput" min="0" max="500" value="0" oninput="amount.value=rangeInput.value">
                                <output id="amount" name="amount" min-velue="0" max-value="500" for="rangeInput">0</output>
                            </div>
                        </div>

                    </div>
                </div>
                <div class="col-lg-9">

                    <asp:DataList ID="DataList1" runat="server" CellPadding="60" DataKeyField="srno" DataSourceID="SqlDataSource1" ForeColor="#333333" Height="743px" Width="571px" RepeatDirection="Horizontal" OnEditCommand="DataList1_EditCommand" RepeatColumns="3" ShowFooter="False" ShowHeader="False" OnItemCommand="DataList1_ItemCommand">
                        <AlternatingItemStyle BackColor="White" />
                        <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                        <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />

                        <ItemStyle BackColor="#EFF3FB" />

                        <ItemTemplate>
                            <table class="w-100">
                                <tr>
                                    <td class="text-start">Product ID
                                                                 <asp:Label ID="Label1" runat="server" Font-Bold="True" Text='<%# Eval("srno") %>'></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="text-center">
                                        <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("img") %>' />
                                    </td>
                                </tr>
                                <tr>
                                    <td class="text-center">
                                        <asp:Label ID="Label2" runat="server" Text='<%# Eval("genName") %>'></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="text-center">Power
                                                                 <asp:Label ID="Label4" runat="server" Text='<%# Eval("powr") %>'></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="text-center">Price
                                                                 <asp:Label ID="Label3" runat="server" Text='<%# Eval("mrp") %>'></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="text-center">Quantity
                                                                 <asp:DropDownList ID="DropDownList1" runat="server">
                                                                     <asp:ListItem>1</asp:ListItem>
                                                                     <asp:ListItem>2</asp:ListItem>
                                                                     <asp:ListItem>3</asp:ListItem>
                                                                     <asp:ListItem>4</asp:ListItem>
                                                                     <asp:ListItem>5</asp:ListItem>

                                                                 </asp:DropDownList>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="text-center">
                                        <asp:ImageButton ID="ImageButton1" runat="server" Height="70px" ImageUrl="~/img/carticom.jpeg" Width="204px" CommandArgument='<%#Eval("srno")%>' CommandName="addtocart" />
                                    </td>
                                </tr>
                            </table>
                        </ItemTemplate>
                        <SelectedItemStyle BackColor="#D1DDF1" ForeColor="#333333" Font-Bold="True" />
                    </asp:DataList>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:MedicalManagementDBConnectionString %>" SelectCommand="SELECT [srno], [img], [genName], [powr], [mrp] FROM [medicins]"></asp:SqlDataSource>
                </div>
            </div>
        </div>
    </div>
    </div>
     </div>
</asp:Content>
