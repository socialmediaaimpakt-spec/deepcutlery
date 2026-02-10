<%@ page language="C#" autoeventwireup="true" inherits="App_Admin_LeftMenu, App_Web_leftmenu.aspx.99b31b33" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Untitled Page</title>
    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script language="javascript" src="../include/js_functions.js"> </script>

    <script type="text/javascript">
	        var td2 = "";
	        function hl  (td) 
	        { 
	            td2 =  document.getElementById("hdnMenuName").value;
	            
	            if (td!=undefined && td!=td2) { document.getElementById(td).className="tab2"; } 
	        }
	        
	        function hl2 (td) 
	        { 
	            
	        if (td!=undefined && td!=td2) { document.getElementById(td).className="tab3"; } }
	        function uhl (td) { if (td!=undefined && td!=td2) { document.getElementById(td).className="tab1"; } }
	        
	        function opn (td) 
	        {
	            var td3=td2; td2=""; uhl(td3); hl2(td); td2=td; 
	            document.getElementById("hdnMenuName").value = td2;
	        }
	        
			function ProcessSideMenu()
			{
			
			}
             function ShowMe(mMe)
             {
                mMe.leftmargin = "0";
             }
            
             function HideMe(mMe)
             {
                mMe.leftmargin = "-20";
             }
    </script>

</head>
<body bgcolor="#FFFFFF" text="#000000" leftmargin="0" topmargin="0">
    <form id="frmleft" runat="server">
    
    <asp:HiddenField ID="hdnMenuName" runat="server" Value="" />
    <asp:Literal ID="litMenuControl" runat="server"></asp:Literal>
    <div height="68px" runat="server" id="tb11" class="tab1" onmouseover="hl(this.id);"
        onclick="opn(this.id); window.open('../LogOut.aspx',&#9;&#9;&#9;&#9;'_top');"
        onmouseout="uhl(this.id);">
        <img class="itm" id="IMG10" src="../Images/logout.gif"><br>
        Log Out
    </div>
    </form>
</body>
</html>
