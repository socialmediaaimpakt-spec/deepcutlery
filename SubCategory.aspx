<%@ page language="C#" masterpagefile="~/deepmetal.master" autoeventwireup="true" inherits="SubCategory, App_Web_subcategory.aspx.cdcab7d2" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Src="~/UserControl/ucCategory.ascx" TagName="UcCategory" TagPrefix="upl2" %>
<%@ Register TagName="Left" TagPrefix="ucLeft" Src="UserControl/ucLeftCategory.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-container col2-left-layout">
        <div class="main container">
            <div class="row">
                <section class="col-main col-sm-9 col-sm-push-3">
        <div class="category-title">
            <h1>
                <asp:Literal ID="litHeading" runat="server"></asp:Literal></h1>
        </div>

    <div>
        <div>
            <upl2:UcCategory ID="category1" runat="server" ctrpagesize="" ctrbook="Category"
                ctrCategoryLevel="1" ctrfoldername="SubCategory" CtrType="Category" ctrseotype="SSCM"
                ctrpage="SubsubCategory" ctrcategorytype="SSCM" />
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
