<%@ page language="C#" autoeventwireup="true" inherits="Admin_Report_DiamondOrderDetail, App_Web_diamondorderdetail.aspx.4ee61fc1" enableEventValidation="false" viewStateEncryptionMode="Never" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script language="JavaScript">
		
	function PageClose() 
	{
		window.close();
	}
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
    <asp:Literal ID="BillRcpt" runat="Server"></asp:Literal>
    <br>
    <div id="IPrint">
        <center>
            <input type="button" value="  Print  " name="B1" onclick="ShowHideMenu();">
            <input type="button" value="Close" name="B12" onclick="PageClose();">
        </center>
    </div>
    </form>

</body>
</html>