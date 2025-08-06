<%@ Page Title="" Language="C#" MasterPageFile="~/uHome.Master" AutoEventWireup="true" CodeBehind="UserHome.aspx.cs" Inherits="MEDICAL_MANAGEMNT_SYSTEM.UserHome" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="css/bootstrap.min.css" rel="stylesheet" />
    <link href="css/style.css" rel="stylesheet" />
    <link href="css/uhome.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid py-5 mb-5 hero-header">

        <h2 class="text-primary">Popular Brands</h2>
        <div style="position:relative;top:0px;left:0px;height: 160px;width: 100%;">
        <div  class="uhom" style="float:left; margin-left:80px; height: auto; overflow:auto; width: 250px;padding-top:0px;padding-left: 30px;">
            <img src="img/1homeopathy.png" height="250px" />
           
        </div>
        <div  class="uhom" style=" float:left; margin-left:60px; height: auto; overflow:auto; width: 250px;padding-top:0px;padding-left: 30px;">
            <img src="img/2ayurvedic.png" height="250px"/>
        </div>
        <div  class="uhom" style=" float:left; margin-left:60px; height: auto; overflow:auto; width: 250px;padding-top:0px;padding-left: 30px;">
            <img src="img/3vitamins_and_supplements_3.jpg" height="250px" />
           
        </div>
        <div  class="uhom" style=" float:right;  margin-right:70px;height: auto; overflow:auto; width: 250px;padding-top:0px;padding-left: 30px;">
            <img src="img/5diabetes_care_ayurveda.png"  height="250px" />
        </div>
      </div>
        <h2 class="text-primary">Health Concerns</h2>
       <div  style="position:relative;top:0px;left:0px;height: 160px;width: 100%; margin-top:30px;">

          <div  class="uhom" style="float:left;  margin-left:80px; height: auto; overflow:auto; width: 250px;padding-top:0px;padding-left: 30px;">
              <img src="img/diabetes_support.png" height="250px" />
          </div>
          <div   class="uhom" style=" float:left;  margin-left:60px; height: auto; overflow:auto; width: 250px;padding-top:0px;padding-left: 30px;">
              <img src="img/womens_care.png" height="250px" />
          </div>
          <div  class="uhom" style=" float:left;  margin-left:60px; height: auto; overflow:auto; width: 250px;padding-top:0px;padding-left: 30px;">
              <img src="img/weight_care.png"  height="250px"/>
          </div>
          <div  class="uhom" style=" float:right;   margin-right:70px;height: auto; overflow:auto; width: 250px;padding-top:0px;padding-left: 30px;">
              <img src="img/bone_and_joint_pain.png" height="250px" />
          </div>
      </div>
     
        <h2 class="text-primary">Order Medicine Online</h2>
        <p>
            Welcome to our one-stop destination for ordering medicines online. Explore the convenience of browsing  
            and purchasing both prescription and non-prescription medicines from the comfort of your home.
        </p>

        <h2 class="text-primary">Benefits of Ordering Medicine Online</h2>
        <p>
            <ul >
                <li><b>Convenience:</b> Order your medicines anytime, anywhere, and receive them at your doorstep.</li>
                <li><b>Access to Information:</b> Detailed information about each medication, including uses and benefits, is just a click away.</li>
                <li><b>Wide Range of Medications:</b> From common over-the-counter drugs to prescription medications, we've got you covered.</li>
            </ul>
        </p>
        <h2 class="text-primary">How It Works</h2>
        <p>
            <ol type="1,2,3">
                <li><b>Browse Medicines:</b> Easily navigate through our user-friendly interface to find the medicines you need.</li>
                <li><b>View Information:</b> Click on any medication to access detailed information about its uses, benefits, and directions for use.</li>
                <li><b>Add to Cart:</b> Click on any medication to add it to your cart for easy and convenient shopping.</li>
                <li><b>Checkout:</b> Provide your details, choose a payment method, and complete your order.</li>
                <li><b>Doorstep Delivery:</b> Sit back and relax as your medicines are delivered to your doorstep.</li>
            </ol>
        </p>
          
        </div>
        
</asp:Content>
