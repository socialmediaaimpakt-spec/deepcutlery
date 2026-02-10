<%@ Page Language="C#" MasterPageFile="~/deepmetal.master" AutoEventWireup="true"
    Inherits="Index, App_Web_index.aspx.cdcab7d2" EnableEventValidation="false" ViewStateEncryptionMode="Never" %>

<%@ Register Src="~/UserControl/ucNewArrivals.ascx" TagName="UcNewArrival" TagPrefix="upl2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <section class="slider-intro">
    <div class="container">
      <div class="the-slideshow slideshow-wrapper">
        <ul style="overflow: hidden;" class="slideshow">
           <li class="slide">
            <p><a href="#"> <img src="images/banner-img.jpg" alt="banner-image"></a></p>
             
              
          </li>
          <li class="slide">
            <p><a href="#"> <img src="images/banner-img1.jpg" alt=""></a></p>
             
          </li>
          <li class="slide">
            <p><a title="#" href="#"> <img src="images/banner-img2.jpg" alt="banner-image"> </a></p>
         
          </li>
          
           <li class="slide">
            <p><a title="#" href="#"> <img src="images/banner-img3.jpg" alt="banner-image"> </a></p>
         
          </li>


 <li class="slide">
            <p><a title="#" href="#"> <img src="images/banner-img4.jpg" alt="banner-image"> </a></p>
         
          </li>        </ul>
        <a href="#" id="home-slides-prev" class="backward browse-button">previous</a> <a href="#" id="home-slides-next" class="forward browse-button">next</a>
        <div id="home-slides-pager" class="tab-pager tab-pager-img tab-pager-ring-lgray"></div>
      </div>
    </div>
  </section>
    <section class="main-container col1-layout home-content-container">
    <div class="container">
      <div class="row">
        <div class="std">
          <div class="best-pro col-lg-12">
            <div class="slider-items-products">
              <div class="new_title center">
                <h2>New Arrivals</h2>
              </div>
<%--              <div id="best-seller-slider" class="product-flexslider hidden-buttons">
                <div class="slider-items slider-width-col4"> --%>
         
                  <div class="item">
                                                         <upl2:UcNewArrival ID="newarrival1" runat="server" ctrpagesize="" ctrAddonStatus="2"
                                            ctrbook="Product" ctrfoldername="Product" CtrType="newarrival" ctrpage="ProductDetail" />
                    
                  </div>

                  
                <%--</div>
              </div>--%>
            </div>
            
            
           
          
            
            
          </div>
          
        </div>
      </div>
    </div>
  </section>
    <section class="main-container col1-layout home-content-container">
    <div class="container">
      <div class="row">
        <div class="std">
          <div class="best-pro col-lg-12">
            <div class="slider-items-products">
              <div class="new_title center">
                <h2>Download</h2>
              </div>

         
             <div class="static-contain">
             

                <table class="data-table">
                     
                      <tbody><tr>
                        <td width="25%" align="center"> <a href="pdf/Binder.pdf" target="_blank"> <img src="images/Binder-thu.jpg" border="0" style="vertical-align:middle;"></a> </td>
                         <td>&nbsp;</td>
                         <td>&nbsp;</td>
                         <td>&nbsp;</td>
                  </tr>
                   <tr>
                        <td align="center"><a href="pdf/Binder.pdf" target="_blank"><strong>Product Brochure</strong></a></td>
                        <td>&nbsp;</td>
                         <td>&nbsp;</td>
                         <td>&nbsp;</td> 
                  </tr>
                      
                   </tbody></table>

  


        
    </div>

               
            </div>
            
            
           
          
            
            
          </div>
          
        </div>
      </div>
    </div>
  </section>
    <!-- End main container -->
    <div class="footer-middle">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <h4>
                        Welcome to Deep Cutlery</h4>
                    <p>
                        A leading brand of stainless steel cutlery in India. Deep Metal Products offers
                        a wide variety of elegant cutlery. Contemporary inspiration fused with classic design.
                        Designs from a bygone era in a modern mould. Our designs are inspirations and an
                        aesthetic add-on to any gastronomic delight.
                    </p>
                    <p>
                        Deep Metal Products believes that quality is fundamental to the creation of any
                        of our products. Stringent quality checks by the best recruits possible ensure that
                        every piece of cutlery that passes through our factory is perfect in every way.
                    </p>
                    <p align="right">
                        <a href="AboutUs.aspx">Read More...</a>
                    </p>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
