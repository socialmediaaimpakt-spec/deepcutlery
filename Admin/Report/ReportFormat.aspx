<%@ page language="C#" autoeventwireup="true" inherits="Admin_Report_ReportFormat, App_Web_reportformat.aspx.4ee61fc1" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>
 <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">
    <script language="JavaScript">	
	function ShowHideMenu()
	{
		document.all("IPrint").style.display='none';
		window.print();
		document.all("IPrint").style.display = '';
	}
    </script>

</head>
<body leftmargin="0" topmargin="0">
    <form id="form1" runat="server">
    <br />
    <asp:Literal ID="OrderbillRcpt" runat="server"></asp:Literal>
    </form>
</body>
</html>
