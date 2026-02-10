<%@ page language="C#" autoeventwireup="true" inherits="Transaction_MaterialIssueManage, App_Web_materialissuemanage.aspx.7637d7fe" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">
    <link href="../Include/zcCalendar.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript">
		function validate() 
		{
			var doc = document.forms[0];
			if (Trim(doc.txtCategoryName.value) == "") 
			{
				alert("Please Enter Category Name...");
				document.forms[0].txtCategoryName.focus()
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
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('txtCategoryName').focus();">
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" />
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <table id="tblMain" cellspacing="0" cellpadding="0" width="99%" align="center">
                <tr>
                    <td valign="top" align="center">
                        <table width="100%" class="tablebg" cellspacing="1" cellpadding="1">
                            <tr>
                                <th colspan="2" align="left">
                                    <font size="2"><b>Material Issue Details</b></font><font size="1">(Field Marks with
                                        * are required)</font>
                                </th>
                            </tr>
                            <tr>
                                <td align="right" class="tableInnerTr" width="20%">
                                    Issue Date*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <table id="" width="100%" cellspacing="0" cellpadding="1" class="tablebg">
                                        <tr class="tableInnerTr">
                                            <td>
                                                <asp:TextBox ID="txtIssueDate" runat="server" MaxLength="25" ReadOnly="true" Width="100px"></asp:TextBox>
                                                &nbsp;<img id="imgCal" runat="server" align="middle" alt="Click to Show Calendar"
                                                    src="../Images/cal.gif" style="cursor: pointer;" />
                                                <asp:CalendarExtender ID="cal" runat="server" CssClass="zcCalendar" Format="dd-MMM-yyyy"
                                                    PopupButtonID="imgCal" TargetControlID="txtIssueDate">
                                                </asp:CalendarExtender>
                                            </td>
                                            <td align="right">
                                                Issue No.&nbsp;
                                            </td>
                                            <td width="30%" align="left">
                                                <b>
                                                    <asp:Label ID="lblNo" runat="server"></asp:Label></b>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" class="tableInnerTr" width="20%">
                                    Member Name*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:DropDownList ID="cmbMember" runat="server">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <th colspan="2" align="left">
                                    <font size="2"><b>Product Details</b></font>
                                </th>
                            </tr>
                            <tr class="tableInnerTr" align="right">
                                <td width="20%">
                                    Category*&nbsp;
                                </td>
                                <td valign="top">
                                    <asp:DropDownList ID="cmbCategory" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbCategory_SelectedIndexChanged">
                                    </asp:DropDownList>
                                    &nbsp;<asp:ImageButton ID="ImgBtnCategory" runat="server" AlternateText="Click For Refresh"
                                        BorderWidth="0px" ImageUrl="../Images/refresh-icon.gif" OnClientClick="" OnClick="ImgBtnCategory_Click" />
                                </td>
                            </tr>
                            <asp:UpdateProgress runat="server" ID="UpdatePanelProgress" DynamicLayout="true">
                                <ProgressTemplate>
                                    <img id="ImgWait" runat="Server" src="../Images/wait.gif" alt="" />
                                    Please Wait...
                                </ProgressTemplate>
                            </asp:UpdateProgress>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    Sub Category&nbsp;
                                </td>
                                <td valign="top">
                                    <asp:DropDownList ID="cmbSubCategory" runat="server" AutoPostBack="true">
                                        <asp:ListItem Value="0">Select SubCategory</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    Product*&nbsp;
                                </td>
                                <td valign="top">
                                    <asp:DropDownList ID="cmbProduct" runat="server">
                                        <asp:ListItem Value="0">Select Product</asp:ListItem>
                                    </asp:DropDownList>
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
