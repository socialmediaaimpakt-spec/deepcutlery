<%@ control language="C#" autoeventwireup="true" inherits="UserControl_ucHelp, App_Web_uchelp.ascx.6be62623" %>

<script language="JavaScript">

        function validateEQ() {
            //var doc = document.forms[0];
            var emailID = document.getElementById("ctl00_help1_txtEmail");

            if (document.getElementById("ctl00_help1_txtName").value == "") {
                alert("Please Enter Name...");
                document.getElementById("ctl00_help1_txtName").focus()
                return false;
            }
            
              if (!validateEmail(Trim(document.getElementById("ctl00_help1_txtEmail").value), 1, 0)) 
                     {
                    alert("Invalid Email Address");
                    document.getElementById("ctl00_help1_txtEmail").focus()
                    return false;
                }         
 
            else {
                return true;
            }
        }
        function testEnterKeyEQ(btn) {
            if (event.keyCode == 13) {
                event.cancelBubble = true;
                event.returnValue = false;
                document.getElementById("ctl00_help1_btnSubmit").click();
            }
        } 
</script>

<script language="javascript">
        function ShowHideDivOnButtonClick() {
            $('#questionbox-side-phonebutton').toggle("slow");
            return false;
        }
</script>

<script language="javascript">
        function ShowDivOnButtonClick() {
            $('#questionbox-side-emailbutton').toggle("slow");
            return false;
        }
</script>

<div class="help_slider">
    <div class="text alignleft">
        Need Help?</div>
    <div class="icons">
        <a class="show_hide" id="questionbox-side-phonebutton" href="javascript:return ShowHideDivOnButtonClick();">
            <i class="icon-phones">&nbsp;</i></a> <a class="show_hide1" id="questionbox-side-emailbutton"
                href="javascript:return ShowDivOnButtonClick();"><i class="icon-email">&nbsp;</i></a>
    </div>
</div>
<div id="hideShow" class="right-side-content" style="display: none;">
    <div class="slider-phone active">
        <h2 class="">
            Talk To Us</h2>
        <h3 class="">
            Available 24/7</h3>
        <p class="textcenter">
            Want to speak to someone? We're here 24/7 to answer any questions. Just call!<br>
            <br>
            <span class="phone-number">+1 800 123 1234</span></p>
        <a id="hideDiv" class="slider-close" href="javascript:return ShowHideDivOnButtonClick();">
        </a>
    </div>
</div>
<div id="hideShow1" style="display: none;">
    <div class="right-side-content active">
        <div class="slider-email active">
            <div id="messages_product_view">
            </div>
            <div id="formSuccess" style="display: none;">
                Your inquiry was submitted and will be responded to as soon as possible. Thank you
                for contacting us.</div>
            <div class="column sixty">
                <h2>
                    Let us know how we can help you.</h2>
                <ul>
                    <li>
                        <label>
                            Name<em class="required">*</em></label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="input-text required-entry validate-email"
                            Style="width: 330px;" />
                    </li>
                    <li>
                        <label>
                            Email<em class="required">*</em></label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="input-text required-entry" Style="width: 330px;" />
                    </li>
                    <li>
                        <label>
                            Telephone</label>
                        <asp:TextBox ID="txtContact" runat="server" CssClass="input-text" Style="width: 330px;" />
                    </li>
                </ul>
            </div>
            <div class="column fourty last">
                <div class="padding">
                    <label>
                        Comment</label>
                    <asp:TextBox ID="txtQuery" TextMode="MultiLine" CssClass="required-entry input-text"
                        runat="server" cols="4" Rows="4" Style="width: 250px;" />
                    <asp:Button ID="btnSubmit" runat="server" OnClick="btnSubmit_Click" OnClientClick="return validateEQ()"
                        Text="Submit" CssClass="button btn-sent" />
                </div>
            </div>
            <a href="javascript:return ShowDivOnButtonClick();" id="hideDiv1" class="slider-close">
            </a>
        </div>
        <!--slider-email active-->
    </div>
    <!--right-side-content hidden1-->
</div>

