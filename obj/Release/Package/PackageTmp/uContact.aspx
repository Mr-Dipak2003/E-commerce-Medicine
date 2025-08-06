<%@ Page Title="" Language="C#" MasterPageFile="~/uHome.Master" AutoEventWireup="true" CodeBehind="uContact.aspx.cs" Inherits="MEDICAL_MANAGEMNT_SYSTEM.uContact" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="css/bootstrap.min.css" rel="stylesheet" />
    <link href="css/style.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid contact py-5">
            <div class="container py-5">
                <div class="p-5 bg-light rounded">
                    <div class="row g-4">
                        <div class="col-12">
                            <div class="text-center mx-auto" style="max-width: 700px;">
                                <h1 class="text-primary">Contact Us!</h1>
                               
                            </div>
                        </div>
                        <div class="col-lg-12">
                            <div class="h-100 rounded">
                                <iframe class="rounded w-100" 
                                style="height: 400px;" src="https://www.google.com/maps/embed?pb=!1m14!1m8!1m3!1d30767295.109313264!2d60.9460277!3d19.7222723!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x30635ff06b92b791%3A0xd78c4fa1854213a6!2sIndia!5e0!3m2!1sen!2sin!4v1706387798184!5m2!1sen!2sin" width="800" height="600" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade" 
                                loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
                            </div>
                        </div>
                        <div class="col-lg-7">
                            <form action="" class="">
                                <h4 class="text-primary">Feedback</h4>
                                <asp:TextBox ID="usrid" runat="server" class="w-100 form-control border-0 py-3 mb-4"  placeholder="Enter Your Email" TextMode="Email"></asp:TextBox>
                                <asp:TextBox ID="name" runat="server" class="w-100 form-control border-0 py-3 mb-4"   placeholder="Your Name"></asp:TextBox>
                                <asp:TextBox ID="massege" runat="server" class="w-100 form-control border-0 py-3 mb-4"   placeholder="Your Message" TextMode="MultiLine" Columns="10" Rows="5"></asp:TextBox>
                                
                                
                                
                                <asp:Button ID="Button1"  runat="server" class="w-100 btn form-control border-secondary py-3 bg-white text-primary " Text="Submit" OnClick="Button1_Click" style="width: 64px" />
                            </form>
                        </div>
                        <div class="col-lg-5">
                            <div class="d-flex p-4 rounded mb-4 bg-white">
                                <i class="fas fa-map-marker-alt fa-2x text-primary me-4"></i>
                                <div>
                                    <h4 class="text-primary">Address</h4>
                                    <p class="mb-2">Kolhapur, Karvir, 416005</p>
                                </div>
                            </div>
                            <div class="d-flex p-4 rounded mb-4 bg-white">
                                <i class="fas fa-envelope fa-2x text-primary me-4"></i>
                                <div>
                                    <h4 class="text-primary">Mail Us</h4>
                                    <p class="mb-2">dipakshelake@gmail.com</p>
                                </div>
                            </div>
                            <div class="d-flex p-4 rounded bg-white">
                                <i class="fa fa-phone-alt fa-2x text-primary me-4"></i>
                                <div>
                                    <h4 class="text-primary">Telephone</h4>
                                    <p class="mb-2">(+012) 3456 7890</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
</asp:Content>
