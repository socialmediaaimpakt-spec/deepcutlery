<%@ page language="C#" autoeventwireup="true" inherits="Master_BrandStoreManage, App_Web_brandstoremanage.aspx.34b57aca" enableEventValidation="false" viewStateEncryptionMode="Never" %>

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
			if (Trim(doc.HdnGridRow.value) == "" || Trim(doc.HdnGridRow.value) == "0") 
			{
				alert("Please Enter Atleast One Product...");
				document.forms[0].BtnAdd.focus();
				return false;
			}
			
			else
			{
				return true;
			}
	    }
	    
	    function validateDetails() 
	    {
	        var doc = document.forms[0];
	        if (doc.cmbCategory.selectedIndex <= 0) 
			{
			    alert("Please Select Category Name ...");
				document.forms[0].cmbCategory.focus();
				return false;
			}
			if (doc.cmbProduct.selectedIndex <= 0) 
			{
			    alert("Please Select Product Name ...");
				document.forms[0].cmbProduct.focus();
				return false;
			}
			if (Trim(doc.TType.value) != "e" && parseFloat(doc.HdnGridRow.value) >= parseFloat(doc.HdnAddOnProductCount.value)) 
			{
				alert("You can add only " + doc.HdnAddOnProductCount.value + " Products.");
				document.forms[0].BtnAdd.focus();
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
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('cmbCategory').focus();">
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
                                    Brand Name*&nbsp;
                                </td>
                                <td valign="top" align="left">
                                    &nbsp;<asp:Label ID="lblBrandName" runat="server"></asp:Label>
                                </td>
                            </tr>
                        </table>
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
                                                    &nbsp;<asp:DropDownList ID="cmbCategory" runat="server" AutoPostBack="true"
                                                        OnSelectedIndexChanged="cmbCategory_SelectedIndexChanged">
                                                    </asp:DropDownList>
                                                </td>
                                            </tr>
                                            <tr class="tableInnerTr">
                                                <td width="20%" align="right">
                                                    Select Sub Category&nbsp;
                                                </td>
                                                <td valign="top">
                                                    &nbsp;<asp:DropDownList ID="cmbSubCategory" runat="server" AutoPostBack="true"
                                                        OnSelectedIndexChanged="cmbSubCategory_SelectedIndexChanged">
                                                        <asp:ListItem Value="0">Select Sub Category</asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                            </tr>
                                            <tr class="tableInnerTr">
                                                <td valign="middle" align="right">
                                                    Product Name*&nbsp;
                                                </td>
                                                <td valign="top">
                                                    &nbsp;<asp:DropDownList ID="cmbProduct" runat="server">
                                                        <asp:ListItem Value="0">Select Product</asp:ListItem>
                                                    </asp:DropDownList>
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
                                                    <asp:HiddenField ID="HdnAddOnProductCount" runat="server" Value="0" />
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
                                                <asp:Panel ID="pnlProduct" runat="server" Width="100%" Height="200px" ScrollBars="Auto">
                                                    <asp:GridView ID="GVProduct" Width="100%" runat="server" CellPadding="0" CellSpacing="0"
                                                        AllowSorting="True" AutoGenerateColumns="False" AlternatingRowStyle-CssClass="DGR_ALTERNATE"
                                                        RowStyle-CssClass="DGR_ITEM" HeaderStyle-CssClass="DGR_HEADER" AllowPaging="false"
                                                        OnRowDeleting="GVProduct_Delete" OnRowEditing="GVProduct_Edit" OnSorting="SortRecords"
                                                        OnRowDataBound="ItemDataBound">
                                                        <Columns>
                                                            <asp:TemplateField HeaderStyle-CssClass="DGR_HEADER">
                                                                <HeaderTemplate>
                                                                    <asp:CheckBox ID="chkAll" onclick="javascript:SelectAllCheckboxes(this);" runat="server"
                                                                        AutoPostBack="false" ToolTip="Select/Deselect All"></asp:CheckBox>
                                                                </HeaderTemplate>
                                                                <ItemTemplate>
                                                                    <asp:CheckBox ID="chkRecordId" runat="server"></asp:CheckBox>
                                                                </ItemTemplate>
                                                                <ItemStyle HorizontalAlign="Center" />
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderStyle-CssClass="DGR_HEADER" HeaderImageUrl="../Images/edit_record-Head.gif"
                                                                ItemStyle-Width="20">
                                                                <ItemTemplate>
                                                                    <asp:ImageButton ID="IMGBtn1" runat="server" CommandName="Edit" AlternateText="Click For Edit Record"
                                                                        ImageUrl="../Images/edit_record.gif" CssClass="ShowHand" BorderWidth="0"></asp:ImageButton>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:BoundField DataField="ProductId" HeaderText="ProductId">
                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HeaderText="Product Name" DataField="ProductName" SortExpression="ProductName"
                                                                HeaderStyle-CssClass="DGR_HEADER">
                                                                <ItemStyle HorizontalAlign="Left" Width="40%"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HeaderText="Sub Category" DataField="SubCategoryName" SortExpression="SubCategoryName"
                                                                HeaderStyle-CssClass="DGR_HEADER">
                                                                <ItemStyle HorizontalAlign="Left" Width="30%"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HeaderText="Category Name" DataField="CategoryName" SortExpression="CategoryName"
                                                                HeaderStyle-CssClass="DGR_HEADER">
                                                                <ItemStyle HorizontalAlign="Left" Width="30%"></ItemStyle>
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
