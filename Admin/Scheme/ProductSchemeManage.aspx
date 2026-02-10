<%@ page language="C#" autoeventwireup="true" inherits="Scheme_ProductSchemeManage, App_Web_productschememanage.aspx.f6997abb" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit.HTMLEditor"
    TagPrefix="HTMLEditor" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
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
			if (Trim(doc.txtSchemeName.value) == "") 
			{
				alert("Please Enter Scheme Name ...");
				document.forms[0].txtSchemeName.focus();
				return false;
			}
			if (doc.cmbCategoryMain.selectedIndex <= 0) 
			{
			    alert("Please Select Category Name ...");
				document.forms[0].cmbCategoryMain.focus();
				return false;
			}
			if (doc.cmbProductMain.selectedIndex <= 0) 
			{
			    alert("Please Select Product Name ...");
				document.forms[0].cmbProductMain.focus();
				return false;
			}
			if (Trim(doc.txtQtyMain.value) == "" || parseFloat(doc.txtQtyMain.value) <= 0) 
			{
				alert("Please Enter Qty ...");
				document.forms[0].txtQtyMain.focus();
				return false;
			}
			if((doc.cmbDiscountTypeMain.selectedIndex == 1) && (parseFloat(doc.txtDiscountValueMain.value) > 100))
			{
			    alert("Please Enter Proper Discount Value...");
			    document.forms[0].txtDiscountValueMain.focus();
			    return false;
			}
//			if (Trim(doc.HdnGridRow.value) == "" || Trim(doc.HdnGridRow.value) == "0") 
//			{
//				alert("Please Enter Atleast One Product...");
//				document.forms[0].BtnAdd.focus()
//				return false;
//			}
			else
			{
				return true;
			}
	    }
	    function validateDetails() 
	    {
	        var doc = document.forms[0];
	        if (doc.cmbCategoryChild.selectedIndex <= 0) 
			{
			    alert("Please Select Category Name ...");
				document.forms[0].cmbCategoryChild.focus();
				return false;
			}
			if (doc.cmbProductChild.selectedIndex <= 0) 
			{
			    alert("Please Select Product Name ...");
				document.forms[0].cmbProductChild.focus();
				return false;
			}
			if (Trim(doc.txtQtyChild.value) == "" || parseFloat(doc.txtQtyChild.value) <= 0) 
			{
				alert("Please Enter Qty ...");
				document.forms[0].txtQtyChild.focus();
				return false;
			}
			if((doc.cmbDiscountTypeChild.selectedIndex == 1) && (parseFloat(doc.txtDiscountValueChild.value) > 100))
			{
			    alert("Please Enter Proper Discount Value...");
			    document.forms[0].txtDiscountValueChild.focus();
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
     	function PressEnterKeyDetails() 
		 {             
			if (event.keyCode == 13) 
			{                    
				event.cancelBubble = true;             
				event.returnValue = false;  
				document.forms[0].BtnAdd.click();    
			}
     	} 
    </script>

</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('txtSchemeName').focus();">
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
    </asp:ToolkitScriptManager>
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Always">
        <ContentTemplate>
            <table id="tblMain" cellspacing="0" cellpadding="0" width="99%" align="center">
                <tr>
                    <td valign="top" align="center">
                        <table class="tablebg" id="tblScheme" cellspacing="1" cellpadding="1" width="100%"
                            align="center" border="0">
                            <tr>
                                <td class="tablebg" colspan="2">
                                    <b>
                                        <%=Session["SearchName"]%>
                                        Details</b>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    <%=Session["SearchName"]%>
                                    Name*&nbsp;
                                </td>
                                <td valign="top" align="left">
                                    &nbsp;<asp:TextBox ID="txtSchemeName" runat="server" MaxLength="100" Width="300px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    Applicable Date&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:TextBox ID="txtApplicableDate" runat="server" MaxLength="25" Width="100px"
                                        ReadOnly="true"></asp:TextBox>
                                    <img id="imgCal" style="cursor: pointer;" runat="server" alt="Click to Show Calendar"
                                        align="middle" src="../Images/cal.gif" />
                                    <asp:CalendarExtender ID="cal" runat="server" PopupButtonID="imgCal" TargetControlID="txtApplicableDate"
                                        Format="dd-MMM-yyyy" CssClass="zcCalendar">
                                    </asp:CalendarExtender>
                                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Duration&nbsp;&nbsp;<asp:TextBox ID="txtDuration"
                                        runat="server" MaxLength="3" Width="50px" CssClass="numinput"></asp:TextBox>(Days)&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;(Note:-
                                    0 days for infinity)
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    Select Category*&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:DropDownList ID="cmbCategoryMain" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbCategoryMain_SelectedIndexChanged">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    Select Sub Category&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:DropDownList ID="cmbSubCategoryMain" runat="server" AutoPostBack="true"
                                        OnSelectedIndexChanged="cmbSubCategoryMain_SelectedIndexChanged">
                                        <asp:ListItem Value="0">Select Sub Category</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    Product Name*&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:DropDownList ID="cmbProductMain" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbProductMain_SelectedIndexChanged">
                                        <asp:ListItem Value="0">Select Product</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    Classification Name&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:DropDownList ID="cmbClassificationMain" runat="server">
                                        <asp:ListItem Value="0">Select Classification</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    Qty&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:TextBox ID="txtQtyMain" runat="server" Width="100px" MaxLength="5" CssClass="numinput"></asp:TextBox>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    Discount*&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:DropDownList ID="cmbDiscountTypeMain" runat="server">
                                        <asp:ListItem Value="0">Value</asp:ListItem>
                                        <asp:ListItem Value="1">Percent</asp:ListItem>
                                    </asp:DropDownList>
                                    &nbsp;&nbsp;<asp:TextBox ID="txtDiscountValueMain" runat="server" MaxLength="10"
                                        Width="100px" CssClass="numinput"></asp:TextBox>
                                </td>
                            </tr>
                        </table>
                        <asp:UpdateProgress runat="server" ID="UpdateProgress1" DynamicLayout="true">
                            <ProgressTemplate>
                                <img id="ImgWait1" runat="Server" src="../Images/wait.gif" alt="" />
                                Please Wait...
                            </ProgressTemplate>
                        </asp:UpdateProgress>
                        <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
                            <ContentTemplate>
                                <asp:UpdatePanel ID="addPanel" runat="server" UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <table class="tablebg" id="tblSchemeDetail" cellspacing="1" cellpadding="1" width="100%"
                                            align="center" border="0">
                                            <tr>
                                                <td class="tablebg" colspan="2">
                                                    <b>Details</b>
                                                </td>
                                            </tr>
                                            <tr class="tableInnerTr">
                                                <td width="20%" align="right">
                                                    Select Category*&nbsp;
                                                </td>
                                                <td valign="top">
                                                    &nbsp;<asp:DropDownList ID="cmbCategoryChild" runat="server" AutoPostBack="true"
                                                        OnSelectedIndexChanged="cmbCategoryChild_SelectedIndexChanged">
                                                    </asp:DropDownList>
                                                </td>
                                            </tr>
                                            <tr class="tableInnerTr">
                                                <td width="20%" align="right">
                                                    Select Sub Category&nbsp;
                                                </td>
                                                <td valign="top">
                                                    &nbsp;<asp:DropDownList ID="cmbSubCategoryChild" runat="server" AutoPostBack="true"
                                                        OnSelectedIndexChanged="cmbSubCategoryChild_SelectedIndexChanged">
                                                        <asp:ListItem Value="0">Select Sub Category</asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                            </tr>
                                            <tr class="tableInnerTr">
                                                <td valign="middle" align="right">
                                                    Product Name*&nbsp;
                                                </td>
                                                <td valign="top">
                                                    &nbsp;<asp:DropDownList ID="cmbProductChild" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbProductChild_SelectedIndexChanged">
                                                        <asp:ListItem Value="0">Select Product</asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                            </tr>
                                            <tr class="tableInnerTr">
                                                <td valign="middle" align="right">
                                                    Classification Name&nbsp;
                                                </td>
                                                <td valign="top">
                                                    &nbsp;<asp:DropDownList ID="cmbClassificationChild" runat="server">
                                                        <asp:ListItem Value="0">Select Classification</asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                            </tr>
                                            <tr class="tableInnerTr">
                                                <td valign="middle" align="right">
                                                    Qty&nbsp;
                                                </td>
                                                <td valign="top">
                                                    &nbsp;<asp:TextBox ID="txtQtyChild" runat="server" Width="100px" MaxLength="5" CssClass="numinput"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr class="tableInnerTr">
                                                <td valign="middle" align="right">
                                                    Discount*&nbsp;
                                                </td>
                                                <td valign="top">
                                                    &nbsp;<asp:DropDownList ID="cmbDiscountTypeChild" runat="server">
                                                        <asp:ListItem Value="0">Value</asp:ListItem>
                                                        <asp:ListItem Value="1">Percent</asp:ListItem>
                                                    </asp:DropDownList>
                                                    &nbsp;&nbsp;<asp:TextBox ID="txtDiscountValueChild" runat="server" MaxLength="10"
                                                        Width="100px" CssClass="numinput"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td class="tableInnerTr" align="center" colspan="2">
                                                    <input id="HdnGridRow" runat="server" name="HdnGridRow" style="width: 8px" type="hidden"
                                                        value="0" />
                                                    <input id="TType" runat="server" name="TType" size="1" style="width: 8px" type="hidden"
                                                        value="a" /><input id="CTId" runat="server" name="CTId" size="1" style="width: 8px"
                                                            type="hidden" value="0" />
                                                    <asp:HiddenField ID="HdnVourcherSchemDetailId" runat="server" Value="0" />
                                                    <asp:Button ID="BtnAdd" runat="server" CssClass="submit" Height="25px" Width="80px"
                                                        Text="Add" BorderWidth="0px" OnClick="BtnAdd_Click"></asp:Button>&nbsp;
                                                    <asp:Button ID="BtnMDelete" runat="server" CssClass="submit" Width="100px" Height="24px"
                                                        BorderWidth="0px" Text="Delete Mark" OnClick="BtnMDelete_Click" />&nbsp;
                                                    <asp:Button ID="BtnUDelete" runat="server" CssClass="submit" Width="120px" Height="24px"
                                                        BorderWidth="0px" Text="Delete UnMark" OnClick="BtnUDelete_Click" />
                                                </td>
                                            </tr>
                                        </table>
                                        <asp:UpdateProgress runat="server" ID="UpdatePanelProgress" DynamicLayout="true">
                                            <ProgressTemplate>
                                                <img id="ImgWait" runat="Server" src="../Images/wait.gif" alt="" />
                                                Please Wait...
                                            </ProgressTemplate>
                                        </asp:UpdateProgress>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                                <br />
                                <table class="tablebg" id="Table1" cellspacing="1" cellpadding="1" width="100%" border="0">
                                    <tr>
                                        <td class="GRIDTITLE" align="center" style="height: 15px">
                                            <font size="2"><b>Manage Existing
                                                <%=Session["SearchName"]%></b>&nbsp;<strong>[Records Found :<asp:Label ID="lblRecCount"
                                                    runat="server" CssClass="MSGRecCount"></asp:Label>]</strong> </font>
                                        </td>
                                    </tr>
                                    <asp:Panel ID="PanelSearchEntry" runat="server" Visible="False" Width="100%">
                                        <tr>
                                            <td class="tableInnerTr" align="center">
                                                <asp:Panel ID="pnlScheme" runat="server" Width="100%" Height="200px" ScrollBars="Auto">
                                                    <asp:GridView ID="GVScheme" Width="100%" runat="server" CellPadding="0" CellSpacing="0"
                                                        AllowSorting="True" AutoGenerateColumns="False" AlternatingRowStyle-CssClass="DGR_ALTERNATE"
                                                        RowStyle-CssClass="DGR_ITEM" HeaderStyle-CssClass="DGR_HEADER" AllowPaging="false"
                                                        OnRowDeleting="GVScheme_Delete" OnRowEditing="GVScheme_Edit" OnSorting="SortRecords"
                                                        OnRowDataBound="ItemDataBound">
                                                        <Columns>
                                                            <asp:TemplateField HeaderImageUrl="..\Images\DELETE.gif" HeaderStyle-HorizontalAlign="Center"
                                                                HeaderStyle-CssClass="DGR_HEADER">
                                                                <ItemStyle HorizontalAlign="center" Width="5%" />
                                                                <ItemTemplate>
                                                                    <asp:ImageButton ID="IMGBtn" runat="server" CommandName="Delete" AlternateText="Click For Delete"
                                                                        ImageUrl="..\Images\DELETEW.gif" BorderWidth="0" CssClass="ShowHand"></asp:ImageButton>
                                                                    <asp:CheckBox ID="chkSchemeId" runat="server"></asp:CheckBox>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderStyle-CssClass="DGR_HEADER" HeaderImageUrl="../Images/edit_record-Head.gif"
                                                                ItemStyle-Width="20">
                                                                <ItemTemplate>
                                                                    <asp:ImageButton ID="IMGBtn1" runat="server" CommandName="Edit" AlternateText="Click For Edit Record"
                                                                        ImageUrl="../Images/edit_record.gif" CssClass="ShowHand" BorderWidth="0"></asp:ImageButton>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:BoundField DataField="ProductSchemeDetailId" HeaderText="ProductSchemeDetailId">
                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="ProductId" HeaderText="ProductId">
                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="ProductClassificationId" HeaderText="ProductClassificationId">
                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HeaderText="Product Name" DataField="ProductName" SortExpression="ProductName"
                                                                HeaderStyle-CssClass="DGR_HEADER">
                                                                <ItemStyle HorizontalAlign="Left" Width="25%"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HeaderText="Classification Name" DataField="ClassificationName" SortExpression="ClassificationName"
                                                                HeaderStyle-CssClass="DGR_HEADER">
                                                                <ItemStyle HorizontalAlign="Left" Width="25%"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HeaderText="Qty" DataField="ProductQty" SortExpression="ProductQty"
                                                                HeaderStyle-CssClass="DGR_HEADER">
                                                                <ItemStyle HorizontalAlign="Center" Width="15%"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="DiscountType" HeaderText="Discount Type" SortExpression="DiscountType"
                                                                ReadOnly="True" ItemStyle-Width="15%" ItemStyle-HorizontalAlign="Center"></asp:BoundField>
                                                            <asp:BoundField HeaderText="Discount Value" DataField="DiscountValue" SortExpression="DiscountValue"
                                                                HeaderStyle-CssClass="DGR_HEADER">
                                                                <ItemStyle HorizontalAlign="Center" Width="15%"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="Discount" HeaderText="Discount">
                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="CategoryId" HeaderText="CategoryId">
                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="SubCategoryId" HeaderText="SubCategoryId">
                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                            </asp:BoundField>
                                                        </Columns>
                                                        <RowStyle CssClass="DGR_ITEM" />
                                                        <HeaderStyle CssClass="DGR_HEADER" />
                                                        <AlternatingRowStyle CssClass="DGR_ALTERNATE" />
                                                    </asp:GridView>
                                                </asp:Panel>
                                            </td>
                                        </tr>
                                    </asp:Panel>
                                </table>
                                <table class="tablebg" id="tbldelete" cellspacing="1" cellpadding="1" width="100%"
                                    border="0">
                                    <tr>
                                        <td class="tableInnerTr" align="center">
                                            <asp:Button ID="BtnSubmit" runat="server" CssClass="submit" Width="80px" Height="25px"
                                                Text="Save" BorderWidth="0px" OnClick="BtnSubmit_Click"></asp:Button>&nbsp;
                                            <asp:Button ID="BtnReset" runat="server" CssClass="submit" Width="80px" Height="25px"
                                                Text="Clear" BorderWidth="0px" OnClick="BtnReset_Click"></asp:Button>
                                        </td>
                                    </tr>
                                </table>
                            </ContentTemplate>
                            <Triggers>
                                <asp:AsyncPostBackTrigger ControlID="BtnAdd" EventName="Click" />
                            </Triggers>
                        </asp:UpdatePanel>
                    </td>
                </tr>
            </table>
        </ContentTemplate>
    </asp:UpdatePanel>
    </form>
</body>
</html>
