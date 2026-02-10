<%@ page language="C#" autoeventwireup="true" inherits="Admin_ReviewDetails, App_Web_reviewdetails.aspx.ae4f2567" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>
     <script language="javascript">
			function PageClose() 
			{
				window.close();
			}
    </script>
    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">
</head>
<body>
    <form id="form1" runat="server">
    <asp:Literal ID="LitDetails" runat="server"></asp:Literal>
    <table cellspacing="1" cellpadding="3" border="0" align="center"
        width="98%">
        <tr >
            <td valign="top" align="center" colspan="5">
                <asp:Button ID="btnClose" runat="server" CssClass="submit" Height="25px" Width="80px"
                    BorderWidth="0px" Text="Close"></asp:Button>
            </td>
        </tr>
    </table>
    </form>
</body>
</html>
