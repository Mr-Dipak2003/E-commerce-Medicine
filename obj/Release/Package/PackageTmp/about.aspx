<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="about.aspx.cs" Inherits="MEDICAL_MANAGEMNT_SYSTEM.about" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="css/StyleSheet1.css" rel="stylesheet" />
    <style type="text/css">
        .auto-style1 {
           
            background-image:url('../images/banner.jpg');
            background-repeat:no-repeat;
            background-size:cover;
            padding-top:70px;
            padding-left:70px;
            height:270px;
            margin-top: 0px;
            font-size:18px;
        }
        .auto-style2 {
             margin-top: 0px;
            height: 145px;
            text-align:center;
            background-color:aliceblue;
        }
 
        .con1
        {
	        margin-left:50px;
	        padding:30px;
	        position:relative;
	        float:left;
	        width:40%;
	        height:140px;
        }
        .con2
        {
	        margin-left:50px;
	        padding:30px;
	        position:relative;
	        float:left;
	        width:40%;
	        height:140px;
        }
        .con1:hover
        {
            background-color:aquamarine;	
            transition-duration:1.5s;
        }
        .con2:hover
        {
            background-color:aquamarine;	
            transition-duration:1.5s;
        }
      
       
        .auto-style3 {
            height: 40px;
            position: relative;
            left:0px;
            top: 296px;
            width: 100%;
        }
      
       
    </style>
</head>

<body>
    <form id="form1" runat="server">

           <div class="box">
       <h3>MEDICAL MANAGEMENT SYSTEM</h3>
       
   </div>   
    <div class="addmenu">
         <a href="addmin.aspx">Home</a>
        <a href="productos.aspx">Products</a>

        <a href="about.aspx">About</a>
        <a href="customerli.aspx">Customers</a>
    </div>

        <div class="auto-style2">
            <h2 style="color: #0000FF">Quality Healthcare Made Simple</h2>
           <h3> Our Mission</h3>
            Practo is on a mission to make quality healthcare affordable and accessible for over a billion+ Indians. We believe in empowering our users with <br />the most accurate, comprehensive, and curated information and care, enabling them to make better healthcare decisions.</p><br />
        </div>
        <div class="auto-style1">
          <div >
              <h2 >Health is a habit</h2>
              <p >It is the journey that takes you to new destinations every day with endless<br />
                  possibilities of life on the back of happiness, energy, and hope. Practo wants to make<br />
                  this journey easy for every Indian and help them live healthier and longer lives.<br />
              </p>

          </div>
        </div>
        <h2>Our offerings</h2>
        <div style="position:relative;">
       <div style="width:40%;height:210px;position:absolute;margin-left:78px;">
 	                Comprehensive medical directory with detailed, verified information about more than a lakh doctor partners across the country<br />
               Online appointment booking at over 9,000 leading hospitals and clinics with doctors who use Practo Prime<br/>
               Online consultation with trusted doctors across 20+ specialities<br/>
               Plus, subscription-based health plans, that provide unlimited online consultations<i>* with doctors 24*7*365<br/>
               *Fair usage policy applicable</i><br/>

       </div>
       <div style="width:40%;height:210px;position:absolute;margin-left:50%;">
 	                Ray, Practo’s award-winning practice management software, which is used by 10,000+ clinics<br/>
               Insta, a full-stack HIMS solution, which is trusted by 500+ clients across 1,200+ facilities<br/>
               Diagnostic Tests through Practo Associate Labs to get samples collected from the comfort and safety of one’s home<br/>
               Medicine delivery by a network of verified pharmacies across the country<br/>
       </div>
    </div>

       <div style="position:relative; margin-top:220px;text-align:center;">
           <h2>Our approach to healthcare</h2><br />
           <p>Providing high-quality, trusted, and accessible healthcare is our reason for being</p><br />
       </div>
       <div style="height:200px;width:350px;float:left;margin-left:60px;font-size:14px;text-align:center;">
           <img src="images/connectlogo.png" height="120px"/><br />
           <h1>Connect</h1><br />
           <p>We understand healthcare goes beyond signs,<br /> symptoms, diagnosis, and treatment.
               It’s about the deep<br /> connection between doctors and patients that leads to<br/>
               continuous care and sustained, better outcomes.</p>
       </div>

       <div style="height:200px;width:350px;float:left;margin-left:60px;font-size:14px;text-align:center;">
           <img src="images/handlogo.jpg" height="120px" /><br />
           <h1>Trust</h1><br />
           <p>
               Practo works on trust. We are aware of the responsibility<br/>
               placed on us by 30 crore+ patients and over a lakh<br/>
               doctors. We always have and always will do everything<br/>
               we possibly can to uphold this trust.
           </p>

       </div>
       <div style="height:200px;width:350px;float:left;margin-left:60px;font-size:14px;text-align:center;">
           <img src="images/eyelogo.png" height="120px" /><br />
            <h1>Transparency</h1><br />
           We believe in full disclosure. We believe in<br />
           communicating openly and honestly, and holding<br/>
           ourselves to the highest ethical standards.<br/>
       </div>
        <div style="background-color:red;" class="auto-style3">
           
        </div>

        </form>
        
</body>
    
</html>
