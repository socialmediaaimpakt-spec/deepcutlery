<%@ page language="C#" autoeventwireup="true" inherits="Admin_Login, App_Web_login.aspx.fdf7a39c" enableviewstatemac="false" enableeventvalidation="false" viewStateEncryptionMode="Never" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="Include/js_functions.js"> </script>

    <link href="Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript">
			function validate() 
			{ 
				var doc = document.forms[0];
				 doc.SWidth.value=screen.width;
			}
			function visibility()
			{
			    if(document.getElementById("ErrorMsg") != null)
			    {
			        document.getElementById("ErrorMsg").style.visibility = "hidden";
			    }
			}
			 function testEnterKey() 
			 {             
				if (event.keyCode == 13) 
 				{                    
 					event.cancelBubble = true;             
					event.returnValue = false;            
					document.forms[0].btnImgLogin.click();    
				}   
         	} 
    </script>

</head>
<body id="Body1" bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0">
    <form id="form1" runat="server">
    <table width="100%" align="center" cellpadding="0" cellspacing="0">
        <tr>
            <td height="150" valign="middle">
                <table width="836" align="center" cellpadding="0" cellspacing="0">
                    <tr>
                        <td>
                            &nbsp;
                        </td>
                        <td width="414" align="center">
                            <img src="Images/logo1.jpg" width="307" height="72">
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td height="252" valign="top" background="Images/centerbg.jpg">
                <table align="center" cellpadding="0" cellspacing="0">
                    <tr>
                        <td>
                            <img src="Images/technology.jpg" aling="middle">
                        </td>
                        <td width="414" height="252" valign="top" background="Images/table.jpg">
                            <table align="center" cellpadding="1" cellspacing="1">
                                <tr>
                                    <td class="text" colspan="2">
                                    &nbsp;
                                    </td>
                                </tr>
                                <tr>
                                    <td class="text" colspan="2">
                                    &nbsp;
                                    </td>
                                </tr>
                                <tr>
                                    <td class="text" colspan="2">
                                    &nbsp;
                                    </td>
                                </tr>
                                <tr>
                                    <td class="text" colspan="2">
                                    &nbsp;
                                    </td>
                                </tr>
                                <tr>
                                    <td class="text" colspan="2">
                                    &nbsp;
                                    </td>
                                </tr>
                                <tr>
                                    <td class="text">
                                        Username:
                                    </td>
                                    <td>
                                        <asp:TextBox ID="txtUserName" runat="server" Width="200px" MaxLength="50"></asp:TextBox>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="text">
                                        Password :
                                    </td>
                                    <td>
                                        <asp:TextBox ID="txtPassword" runat="server" Width="200px" TextMode="Password" MaxLength="20"></asp:TextBox>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="2" class="text">
                                        <asp:HiddenField ID="SWidth" runat="server" />
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="2" align="center" class="text">
                                        <asp:Button ID="btnImgLogin" class="submit" runat="server" Text="Login" OnClick="btnImgLogin_Click" />
                                    </td>
                                </tr>
                            </table>
                            <br>
                            <asp:Panel ID="ErrorMsg" runat="server" Visible="false">
                                <table width="90%" align="center" cellpadding="3" cellspacing="1" bgcolor="#ffecb4">
                                    <tr>
                                        <td height="28" bgcolor="#FFFBB4">
                                            <table width="98%" align="center">
                                                <tr>
                                                    <td class="red" align="center" valign="top">
                                                        <img src="Images/error.jpg" width="24" height="17">
                                                        &nbsp;
                                                        <asp:Label ID="lblError" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                </table>
                            </asp:Panel>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td valign="top">
                <table width="836" align="center" cellpadding="0" cellspacing="0">
                    <tr>
                        <td>
                            &nbsp;
                        </td>
                        <td width="414" height="39" valign="bottom" background="Images/watermark.jpg">
                            <table width="98%" align="center" cellpadding="0" cellspacing="0">
                                <tr>
                                    <td align="center" valign="top" class="blue">
                                        <a href="http://www.dreamsoftindia.com" target="_blank" class="blue">www.dreamsoftindia.com</a>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
    </form>
</body>
</html>
