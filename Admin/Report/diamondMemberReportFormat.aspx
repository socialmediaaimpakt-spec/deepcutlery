<%@ page language="C#" autoeventwireup="true" inherits="Admin_Report_diamondMemberReportFormat, App_Web_diamondmemberreportformat.aspx.4ee61fc1" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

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

