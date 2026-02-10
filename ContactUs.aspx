<%@ page language="C#" masterpagefile="~/deepmetal.master" autoeventwireup="true" inherits="ContactUs, App_Web_contactus.aspx.cdcab7d2" enableEventValidation="false" viewStateEncryptionMode="Never" %>
    <%@ Register TagName="Left" TagPrefix="ucLeft" Src="UserControl/ucLeftCategory.ascx" %>
<%@ Register Src="UserControl/UcContent.ascx" TagName="UcContent" TagPrefix="UcContent" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
 <div class="main-container col2-left-layout">
        <div class="main container">
            <div class="row">
                <section class="col-main col-sm-9 col-sm-push-3">
           <div class="category-title">
            <h1>Contact Us</h1>
          </div>

    <div>
        <div>
             <UcContent:UcContent ID="UcContent1" runat="server" ctrEventCode="CU" blnPaging="false"
        ctrSEOType="CU" />
        </div>
        
    </div>
    </section>
                <aside class="col-right sidebar col-sm-3 col-xs-12 col-sm-pull-9">
        <div>
           
            <ucLeft:Left ID="left1" runat="server" />
        </div>
        </aside>
            </div>
        </div>
    </div>

</asp:Content>
