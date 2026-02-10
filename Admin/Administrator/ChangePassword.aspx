<%@ page language="C#" autoeventwireup="true" inherits="Administrator_ChangePassword, App_Web_changepassword.aspx.ebdf8685" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>::: WELCOME TO DSITSPL 10.0 :::</title>
    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script language="javascript">
			function validate() 
			{
			var doc = document.forms[0];
						
			   if (doc.txtOldPassword.value == "") 
				{
					alert("Please Enter Old Password...");
					document.forms[0].txtOldPassword.focus()
			        return false;
				}
				if (doc.txtNewPassword.value == "")
                {
                    alert("Please Enter New Password...");
                    document.forms[0].txtNewPassword.focus()
                    return false;
                }
				if (doc.txtNewPassword.value != doc.txtConfPassword.value)
                {
                    alert("No Match Your New Password And Confirm Password...");
                    document.forms[0].txtNewPassword.focus()
                    return false;
                }
                if (doc.txtOldPassword.value == doc.txtNewPassword.value) 
				{
					alert("Old Password and New Password should not be Same...");
					document.forms[0].txtNewPassword.focus()
					return false;
				}
                
	       }				
		function ClearChangePassword()
		{
			document.all['txtOldPassword'].value = "";
			document.all['txtNewPassword'].value = "";
			document.all['txtConfPassword'].value = "";
			return true;
		}
    </script>

</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0">
    <form id="form1" runat="server">
    <table cellspacing="0" cellpadding="0" width="100%" align="center">
        <tr>
            <td valign="top" align="center">
                <table id="Table3" cellspacing="0" cellpadding="0" width="99%" align="center" border="0">
                    <tr>
                        <td class="tableInnertr" style="height: 13px" align="left" colspan="2">
                            <asp:Label ID="LblPageTitle" runat="server" CssClass="PageTitle"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td class="tableInnertr" align="center" colspan="2">
                            <asp:Label ID="lblError" runat="server" CssClass="OperationMessage"></asp:Label>
                        </td>
                    </tr>
                </table>
                <br>
                <table class="tablebg" id="Table11" cellspacing="1" cellpadding="1" width="99%" align="center"
                    border="0">
                    <tr>
                        <td class="tablebg" align="center" colspan="2">
                            <font size="2"><b>Change Password</b></font>
                        </td>
                    </tr>
                    <tr>
                        <td class="tableInnerTr" align="left">
                            Old Password*
                        </td>
                        <td class="tableInnerTr" align="left">
                            <asp:TextBox ID="txtOldPassword" runat="server" MaxLength="50" Width="304px" TextMode="Password"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="tableInnerTr" align="left">
                            New Password*
                        </td>
                        <td class="tableInnerTr" align="left">
                            <asp:TextBox ID="txtNewPassword" runat="server" Width="304px" MaxLength="50" TextMode="Password"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="tableInnerTr" align="left">
                            Confirm Password*
                        </td>
                        <td class="tableInnerTr" align="left">
                            <asp:TextBox ID="txtConfPassword" runat="server" Width="304px" MaxLength="50" TextMode="Password"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="tableInnerTr" align="center" colspan="2">
                            <asp:Button ID="BtnSubmit" runat="server" CssClass="submit" Width="80px" Height="25px"
                                BorderWidth="0px" Text="Save" OnClick="BtnSubmit_Click"></asp:Button>&nbsp;<asp:Button
                                    ID="BtnReset" runat="server" CssClass="submit" Width="80px" Height="25px" BorderWidth="0px"
                                    Text="Clear" OnClick="BtnReset_Click"></asp:Button>
                        </td>
                    </tr>
                </table>
                <br>
            </td>
        </tr>
    </table>
    </form>
</body>
</html>
