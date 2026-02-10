<%@ page language="C#" autoeventwireup="true" inherits="Admin_Default, App_Web_default.aspx.fdf7a39c" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>
    <meta http-equiv="refresh" content="2; URL=index.aspx">

    <script language="javascript">
			window.moveTo(0,0);
			if (document.all) 
			{
				top.window.resizeTo(screen.availWidth,screen.availHeight);
			}
			else if (document.layers||document.getElementById) 
			{
				if (top.window.outerHeight<screen.availHeight||top.window.outerWidth<screen.availWidth)
				{
					top.window.outerHeight = screen.availHeight;
					top.window.outerWidth = screen.availWidth;
				}
			}
    </script>

</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0">
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" />
  
    </form>
</body>
</html>
