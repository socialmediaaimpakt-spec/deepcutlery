<%@ page language="C#" autoeventwireup="true" inherits="Master_SubSubCategoryManage, App_Web_subsubcategorymanage.aspx.34b57aca" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>..:: BCT Div (S & T Department) ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript">
		function validate() 
		{
			var doc = document.forms[0];
			if (doc.cmbCategory.selectedIndex == 0) 
			{
			    alert("Please Select Category...");
			    document.forms[0].cmbCategory.focus();
			    return false;
			}
			if (Trim(doc.txtSubSubCategoryName.value) == "") 
			{
				alert("Please Enter Sub Category Name...");
				document.forms[0].txtSubSubCategoryName.focus();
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
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('cmbCategory').focus();">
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
                                <th colspan="2" align="left">
                                    <font size="2"><b>Manage
                                        <%=Session["SearchName"]%>
                                    </b></font><font size="1">(Field Marks with * are required)</font>
                                </th>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Category Name*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:DropDownList ID="cmbCategory" runat="server" AutoPostBack="true"
                                        onselectedindexchanged="cmbCategory_SelectedIndexChanged">
                                    </asp:DropDownList>
                                    &nbsp;
                                    <asp:ImageButton ID="ImgBtnCategory" runat="server" AlternateText="Click For Refresh"
                                        BorderWidth="0px" ImageUrl="../Images/refresh-icon.gif" OnClick="ImgBtnCategory_Click" />
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="15%" align="right">
                                    Sub Category Level&nbsp;
                                </td>
                                <td valign="top">
                                    <asp:DropDownList ID="cmbLevel" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbLevel_SelectedIndexChanged">
                                        <asp:ListItem Value="5">Select Sub Category Level</asp:ListItem>
                                        <%--<asp:ListItem Value="1">Sub Category Level 1</asp:ListItem>--%>
                                        <asp:ListItem Value="2">Level 2</asp:ListItem>
                                        <asp:ListItem Value="3">Level 3</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                                <tr>
                                    <td class="tableInnerTr" width="20%" align="right">
                                        Sub Category level 1*&nbsp;
                                    </td>
                                    <td class="tableInnerTr" width="80%">
                                        <asp:DropDownList ID="cmbSubCategory" runat="server" AutoPostBack="true"
                                            onselectedindexchanged="cmbSubCategory_SelectedIndexChanged">
                                            <asp:ListItem Value="0">Select Sub Category</asp:ListItem>
                                        </asp:DropDownList>
                                        &nbsp;
                                        <asp:ImageButton ID="ImgBtnSubCategory" runat="server" AlternateText="Click For Refresh"
                                            BorderWidth="0px" ImageUrl="../Images/refresh-icon.gif" />
                                    </td>
                                </tr>
                                <asp:Panel ID="pnlSubCategory" Visible="false" runat="server">
                                    <tr>
                                        <td class="tableInnerTr" width="20%" align="right">
                                            Sub Category level 2*&nbsp;
                                        </td>
                                        <td class="tableInnerTr" width="80%">
                                            <asp:DropDownList ID="cmbSubCategoryLevel2" runat="server">
                                                <asp:ListItem Value="0">Select Sub Category</asp:ListItem>
                                            </asp:DropDownList>
                                            &nbsp;
                                            <asp:ImageButton ID="ImgBtnSubCategory2" runat="server" AlternateText="Click For Refresh"
                                                BorderWidth="0px" ImageUrl="../Images/refresh-icon.gif" />
                                        </td>
                                    </tr>
                                </asp:Panel>
                                <tr>
                                    <td class="tableInnerTr" width="20%" align="right">
                                        Sub Category Name*&nbsp;
                                    </td>
                                    <td class="tableInnerTr" width="80%">
                                        <asp:TextBox ID="txtSubSubCategoryName" runat="server" Width="255px" MaxLength="255"></asp:TextBox>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="tableInnerTr" width="20%" align="right">
                                        Sub Category Code&nbsp;
                                    </td>
                                    <td class="tableInnerTr" width="80%">
                                        <asp:TextBox ID="txtSubSubCategoryCode" runat="server" Width="255px" MaxLength="255"></asp:TextBox>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="tableInnerTr" width="20%" align="right">
                                        Status&nbsp;
                                    </td>
                                    <td align="left" valign="top" class="tableInnerTr">
                                        <asp:CheckBox ID="chkStatus" runat="server" Text=" Active" Checked="true" CssClass="chkTxt"
                                            AutoPostBack="true" OnCheckedChanged="chkStatus_CheckedChanged" />
                                    </td>
                                </tr>
                                <tr>
                                    <td class="tableInnerTr" align="center" colspan="2">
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
