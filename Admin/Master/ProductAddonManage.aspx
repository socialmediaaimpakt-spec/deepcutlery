<%@ page language="C#" autoeventwireup="true" inherits="Master_ProductAddonManage, App_Web_productaddonmanage.aspx.34b57aca" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit.HTMLEditor"
    TagPrefix="HTMLEditor" %>
<%--<%@ Register TagPrefix="FTB" Namespace="FreeTextBoxControls" Assembly="FreeTextBox" %>--%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml" lang="en" xml:lang="en">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript">
        function validate() 
	    {
            //var combo = document.getElementById("cmbCategory_HiddenField").value; // SelectedValue
            //var combo = document.getElementById("cmbCategory_TextBox").value; // SelectedText
            var i=0;
            var doc = document.forms[0];
            if (doc.cmbCategory.selectedIndex == 0) 
			{
			    alert("Please Select Category...");
			    document.forms[0].cmbCategory.focus();
			    return false;
			}
		    if (doc.cmbSubCategory.selectedIndex == 0) 
			{
			    alert("Please Select Sub Category...");
			    document.forms[0].cmbSubCategory.focus();
			    return false;
			}
			if (doc.cmbProduct.selectedIndex == 0) 
			{
			    alert("Please Select Product Name...");
			    document.forms[0].cmbProduct.focus();
			    return false;
			}
			for(i=0;i<doc.HdnCount.value ;i++)
			{
			   var ObjAddOn = document.getElementById("ObjAddOn_" + i.toString());
			   if (ObjAddOn.getAttribute("Validation")=='Y')
			   {
			        if(ObjAddOn.getAttribute("DataType")=='TT' || ObjAddOn.getAttribute("DataType")=='TN')
			        {
			            if(ObjAddOn.value=="")
			            {
			                alert("Please Enter " + ObjAddOn.getAttribute("Label") + "...");
			                ObjAddOn.focus();
			                return false;
			            }
			            if(IsNumber(ObjAddOn.value)==false && ObjAddOn.getAttribute("DataType")=='TN')
			            {
			                 alert("Please Enter Numeric Value For " + ObjAddOn.getAttribute("Label") + "...");
			                 ObjAddOn.focus();
			                 return false;
			            }
			         }
			         if(ObjAddOn.getAttribute("DataType")=='TD')
		            {
			            if(ObjAddOn.selectedIndex == 0)
			            {
			                alert("Please Select " + ObjAddOn.getAttribute("Label") + "...");
			                ObjAddOn.focus();
			                return false;
			            }
		            }
			   }
			}
			return true;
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
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('cmbCategory').focus();">
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager runat="Server" EnablePartialRendering="true" ID="ScriptManager1" />
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Always">
        <ContentTemplate>
            <table class="tablebg" id="Table15" cellspacing="1" cellpadding="1" width="99%" align="center"
                border="0">
                <tr>
                    <td class="tablebg" colspan="4">
                        <b>Product-Addon Details</b>
                    </td>
                </tr>
                <tr class="tableInnerTr" align="right">
                    <td width="15%">
                        Category*&nbsp;
                    </td>
                    <td valign="top" align="left" colspan="3">
                        <table class="tablebg" id="tbl2" runat="server" width="100%" border="0" align="right"
                            valign="top" cellpadding="0" cellspacing="0">
                            <tr valign="top">
                                <td align="left" valign="top" class="tableInnerTr" width="400px">
                                    <asp:DropDownList ID="cmbCategory" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbCategory_SelectedIndexChanged">
                                    </asp:DropDownList>
                                    &nbsp;<asp:ImageButton ID="ImgBtnCategory" runat="server" AlternateText="Click For Refresh"
                                        BorderWidth="0px" ImageUrl="../Images/refresh-icon.gif" OnClientClick="" OnClick="ImgBtnCategory_Click" />
                                </td>
                                <td align="right" valign="middle" class="tableInnerTr" width="150px">
                                Template Sub Category&nbsp;
                                </td>
                                <td align="left" valign="top" class="tableInnerTr">
                                    &nbsp;<asp:DropDownList ID="cmbTemplateSubCategory" runat="server" AutoPostBack="true"
                                        OnSelectedIndexChanged="cmbTemplateSubCategory_SelectedIndexChanged">
                                         <asp:ListItem Value="0">Select Template Sub Category</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr class="tableInnerTr">
                    <td width="15%" align="right">
                        Sub Category Level&nbsp;
                    </td>
                    <td valign="top" colspan="3">
                        <asp:DropDownList ID="cmbLevel" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbLevel_SelectedIndexChanged">
                            <asp:ListItem Value="5">Select Sub Category Level</asp:ListItem>
                            <asp:ListItem Value="1">Sub Category Level 1</asp:ListItem>
                            <asp:ListItem Value="2">Sub Category Level 2</asp:ListItem>
                            <asp:ListItem Value="3">Sub Category Level 3</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <asp:UpdateProgress runat="server" ID="UpdatePanelProgress" DynamicLayout="true">
                    <ProgressTemplate>
                        <img id="ImgWait" runat="Server" src="../Images/wait.gif" alt="" />
                        Please Wait...
                    </ProgressTemplate>
                </asp:UpdateProgress>
                <tr class="tableInnerTr">
                    <td width="15%" align="right">
                        Product Sub Category&nbsp;
                    </td>
                    <td valign="top" colspan="3">
                        <asp:DropDownList ID="cmbSubCategory" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbSubCategory_SelectedIndexChanged">
                            <asp:ListItem Value="0">Select Product SubCategory</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr class="tableInnerTr">
                    <td width="15%" align="right">
                        Product&nbsp;
                    </td>
                    <td valign="top" colspan="3">
                        <asp:DropDownList ID="cmbProduct" runat="server">
                            <asp:ListItem Value="0">Select Product</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <asp:Panel ID="pnlControl" runat="server" Height="20px" ScrollBars="Auto">
                </asp:Panel>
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
            <asp:HiddenField ID="HdnCount" runat="server" Value="0" />
            <asp:HiddenField ID="HdnTemplateId" runat="server" Value="0" />
            <asp:HiddenField ID="HdnAddOnDetailsId" runat="server" Value="0" />
        </ContentTemplate>
    </asp:UpdatePanel>
    </form>
</body>
</html>
