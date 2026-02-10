<%@ page language="C#" masterpagefile="~/deepmetal.master" autoeventwireup="true" inherits="EThankU, App_Web_ethanku.aspx.cdcab7d2" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register TagName="Left" TagPrefix="ucLeft" Src="UserControl/ucLeftCategory.ascx" %>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-container col2-left-layout">
        <div class="main container">
            <div class="row">
                <section class="col-main col-sm-9 col-sm-push-3">
           <div class="category-title">
            <h1>Thank You</h1>
          </div>

    <div>
        <div class="category-title">
         <h1><br /><br /><br /><br /> Thank you very much for your query, we will get back to you soon.</h1>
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
