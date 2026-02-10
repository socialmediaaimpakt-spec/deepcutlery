<%@ control language="C#" autoeventwireup="true" inherits="UserControl_ucLeftCategory, App_Web_ucleftcategory.ascx.6be62623" %>

<script type="text/javascript" src="js/animatedcollapse.js"></script>

<script language="javascript" type="text/javascript">
    function SetWidthToAuto(drpLst) {
        if (isIE > -1) {
            drpLst.style.width = "auto";
        }
    }

    function validate12() {
        if (document.getElementById("ctl00_ContentPlaceHolder1_left1_txtName").value == "Name") {
            alert("Please Enter  Name...");
            document.getElementById("ctl00_ContentPlaceHolder1_left1_txtName").focus();
            return false;
        }
        if (document.getElementById("ctl00_ContentPlaceHolder1_left1_txtEmail").value == "Email Address") {
            alert("Please Enter your Email ID");
            document.getElementById("ctl00_ContentPlaceHolder1_left1_txtEmail").focus()
            return false;
        }
             if (!validateEmail(document.getElementById("ctl00_ContentPlaceHolder1_left1_txtEmail").value, 1, 0)) 
                     {
                    alert("Invalid Email Address");
                    document.getElementById("ctl00_ContentPlaceHolder1_left1_txtEmail").focus()
                    return false;
       }
        if (document.getElementById("ctl00_ContentPlaceHolder1_left1_txtContactNo").value == "Contact No.") {
            alert("Please Enter Contact No. ...");
            document.getElementById("ctl00_ContentPlaceHolder1_left1_txtContactNo").focus()
            return false;
        }

        if (document.getElementById("ctl00_ContentPlaceHolder1_left1_txtComment").value == "Comments") {
            alert("Please Enter Comments...");
            document.getElementById("ctl00_ContentPlaceHolder1_left1_txtComment").focus()
            return false;
        }

        else {
            return true;
        }
    }
</script>

<script type="text/javascript">
     var flag = '<%=Session["hd"] %>';
     var flag1 = "<%=Request.QueryString["Counter"]%>";
  
    if(flag1=="")
    {
        flag1=0;
    }
  
    
    for(i=0;i<flag;i++)
    {
   
       if (flag1 !== "")
       {
            if(i==flag1-1)
            {
            animatedcollapse.addDiv('content'+(i+1), 'fade=0,speed=500,group=pets,hide=0')
            }
            else
            {
                
              animatedcollapse.addDiv('content'+(i+1), 'fade=0,speed=500,group=pets,hide=1')    
            }
        }
        else
        {
          animatedcollapse.addDiv('content'+(i+1), 'fade=0,speed=500,hide=0') 
        }
        
   }
   
    animatedcollapse.ontoggle=function($, divobj, state)
    { 
    }
    animatedcollapse.init()
var formInUse = false;

</script>

<asp:UpdatePanel ID="MainUpdatePanel" runat="server" UpdateMode="Conditional">
    <ContentTemplate>
        <asp:Literal ID="litLeftCategory" runat="server"></asp:Literal>
        <asp:HiddenField ID="hdnCID" runat="server" />
        <div class="block block-subscribe" style="margin-top: 30px">
            <div class="block-title">
                Quick Enquiry
            </div>
            <div style="height: 15px">
            </div>
            <div style="padding: 2px;">
                <div>
                    <asp:TextBox ID="txtName" runat="server" onfocus="if(this.value=='Name'){this.value=''};"
                        onblur="if(this.value==''){this.value='Name'};" value="Name" CssClass="input-text"></asp:TextBox>
                </div>
                <div style="height: 10px">
                </div>
                <div>
                    <asp:TextBox ID="txtEmail" runat="server" onfocus="if(this.value=='Email Address'){this.value=''};"
                        onblur="if(this.value==''){this.value='Email Address'};" value="Email Address"
                        CssClass="input-text"></asp:TextBox>
                </div>
                <div style="height: 10px">
                </div>
                <div>
                    <asp:TextBox ID="txtContactNo" runat="server" onfocus="if(this.value=='Contact No.'){this.value=''};"
                        onblur="if(this.value==''){this.value='Contact No.'};" value="Contact No." CssClass="input-text"></asp:TextBox>
                </div>
                <div style="height: 10px">
                </div>
                <div>
                    <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" onfocus="if(this.value=='Address'){this.value=''};"
                        onblur="if(this.value==''){this.value='Address'};" Text="Address" CssClass="input-text"></asp:TextBox>
                </div>
                <div style="height: 10px">
                </div>
                <div>
                    <asp:TextBox ID="txtComment" runat="server" TextMode="MultiLine" onfocus="if(this.value=='Comments'){this.value=''};"
                        onblur="if(this.value==''){this.value='Comments'};" Text="Comments" CssClass="input-text"></asp:TextBox>
                </div>
                <div style="height: 10px">
                </div>
                <div class="buttons-set">
                    <asp:Button ID="btnSubmit" runat="server" CssClass="button submit" Text="Submit"
                        OnClick="btnSubmit_Click" />
                </div>
            </div>
    </ContentTemplate>
</asp:UpdatePanel>
