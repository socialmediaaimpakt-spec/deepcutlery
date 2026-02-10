<%@ page language="C#" autoeventwireup="true" inherits="LanguageChange, App_Web_languagechange.aspx.34b57aca" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript">
		function validate() 
		{
			var doc = document.forms[0];
			  if (doc.ddlLanguageID.selectedIndex == 0) 
			{
			    alert("Please Select Country...");
			    document.forms[0].ddlLanguageID.focus();
			    return false;
			}
			else
			{
				return true;
			}
		 }
		 function PressEnterKey() 
		 {             
			if (event.keyCode == 13) 
			{                    
				event.cancelBubble = true;             
				event.returnValue = false;            
				document.forms[0].BtnSubmit.click();    
			}   
     	} 
    </script>

</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('ddlLanguageID').focus();">
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" />
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <table id="tblMain" cellspacing="0" cellpadding="0" width="99%" align="center">
                <tr>
                    <td valign="top" align="center">
                        <table width="100%" class="tablebg" cellspacing="1" cellpadding="1">
                            <tr>
                                <th colspan="4" align="left">
                                    <font size="2"><b>Manage Country </b></font><font size="1">(Field Marks with * are
                                        required)</font>
                                </th>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                   <asp:Label ID="lblLanguageType" runat="server"></asp:Label>&nbsp;
                                </td>
                                <td class="tableInnerTr" width="20%" align="left" >&nbsp;
                                   <asp:Label ID="LbllanguageName" CssClass="MenuLeft" runat="server"></asp:Label>
                                </td>
                                <td class="tableInnerTr" width="10%" align="right" > Change To</td>
                                <td class="tableInnerTr" width="30%"><asp:DropDownList ID="ddlLanguageID" runat="server"></asp:DropDownList></td>
                            </tr>
                         
                            <tr>
                                <td class="tableInnerTr" align="center" colspan="4">
                                    &nbsp;
                                    <asp:Button ID="BtnSubmit" runat="server" CssClass="submit" Height="25px" Width="80px"
                                        Text="Update" BorderWidth="0px" onclick="BtnSubmit_Click" ></asp:Button>&nbsp;
                                    </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="BtnSubmit" />
        </Triggers>
    </asp:UpdatePanel>
    </form>
</body>
</html>
