<%@ page language="C#" autoeventwireup="true" inherits="ForeignExchangeManage, App_Web_foreignexchangemanage.aspx.6c5a0da7" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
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
		    if (doc.cmbCurrency.selectedIndex == 0) 
			{
			    alert("Please Select Currency...");
			    document.forms[0].cmbCountry.focus();
			    return false;
			}
			if (Trim(doc.txtBuyingRate.value) == "") 
			{
				alert("Please Enter Buying Rate...");
				document.forms[0].txtBuyingRate.focus()
				return false;
			}
			if (Trim(doc.txtSellingRate.value) == "") 
			{
				alert("Please Enter Selling Rate...");
				document.forms[0].txtSellingRate.focus()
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
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('cmbCurrency').focus();">
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <table id="tblMain" cellspacing="0" cellpadding="0" width="99%" align="center">
                <tr>
                    <td valign="top" align="center">
                        <table width="100%" class="tablebg" cellspacing="1" cellpadding="1">
                            <tr>
                                <th colspan="4" align="left">
                                    <font size="2"><b>Manage State </b></font><font size="1">(Field Marks with * are required)</font>
                                </th>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Currency Name*&nbsp;
                                </td>
                                <td class="tableInnerTr" colspan="3">
                                    <asp:DropDownList ID="cmbCurrency" runat="server">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td width="20%" class="tableInnerTr" align="right">
                                Buying Rate
                                </td>
                                <td width="5%" class="tableInnerTr">
                                    <asp:TextBox ID="txtBuyingRate" CssClass="numInput" runat="server"></asp:TextBox>
                                </td>
                                <td width="20%" class="tableInnerTr"  align="right" >
                                Selling Rate
                                </td>
                                <td  class="tableInnerTr">
                                <asp:TextBox ID="txtSellingRate" CssClass="numInput" runat="server"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" align="center" colspan="4">
                                    <asp:Button ID="BtnSaveAs" runat="server" CssClass="submit " Width="80px" Height="25px"
                                        Text="Save As" BorderWidth="0px" OnClick="BtnSaveAs_Click"></asp:Button>&nbsp;
                                    <asp:Button ID="BtnSubmit" runat="server" CssClass="submit" Height="25px" Width="80px"
                                        Text="Save" BorderWidth="0px" OnClick="BtnSubmit_Click"></asp:Button>&nbsp;
                                    <asp:Button ID="BtnReset" runat="server" CssClass="submit" Height="25px" Width="80px"
                                        Text="Reset" BorderWidth="0px" OnClick="BtnReset_Click"></asp:Button>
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
