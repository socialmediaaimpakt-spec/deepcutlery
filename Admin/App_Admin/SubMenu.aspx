<%@ page language="C#" autoeventwireup="true" inherits="App_Admin_SubMenu, App_Web_submenu.aspx.99b31b33" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">
</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" >
    <form id="form1" runat="server">
    <table width="100%" border="0" cellspacing="0" cellpadding="0" align="center" valign="top">
        <tr valign="middle" class="submit" id="menu">
            <asp:Literal ID="litMenuControl" runat="server"></asp:Literal>
        </tr>
    </table>
    </form>
</body>

<script type="text/javascript">
	     tabset = new Array ();
	     function opn(page,i) { window.open (page + "?tab=" + i +"&RandomKey=" + Math.random() * Date.parse(new Date()), "_self"); }
</script>

</html>
