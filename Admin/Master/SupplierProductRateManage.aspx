<%@ page language="C#" autoeventwireup="true" inherits="Product_SupplierProductRateManage, App_Web_supplierproductratemanage.aspx.34b57aca" enableEventValidation="false" viewStateEncryptionMode="Never" %>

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
//	        var doc = document.forms[0];
//			if (Trim(doc.HdnGridRow.value) == "" || Trim(doc.HdnGridRow.value) == "0") 
//			{
//				alert("Please Enter Atleast One Product...");
//				document.forms[0].BtnAdd.focus()
//				return false;
//			}
//			else
//			{
				return true;
//			}
	    }
	    function validateCategory() 
	    {
	        var doc = document.forms[0];
			if (doc.cmbCategory.selectedIndex <= 0) 
			{
			    alert("Please Select Category Name ...");
				document.forms[0].cmbCategory.focus();
				return false;
			}
			else
			{
				return true;
			}
	    }
	    function validateSubCategory() 
	    {
	        var doc = document.forms[0];
			if (doc.cmbSubCategory.selectedIndex <= 0) 
			{
			    alert("Please Select Sub Category Name ...");
				document.forms[0].cmbSubCategory.focus();
				return false;
			}
			else
			{
				return true;
			}
	    }
	    function validateBrand() 
	    {
	        var doc = document.forms[0];
			if (doc.cmbBrand.selectedIndex <= 0) 
			{
			    alert("Please Select Brand Name ...");
				document.forms[0].cmbBrand.focus();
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
			if (Trim(doc.txtRate.value) == "" || parseFloat(doc.txtRate.value) <= 0) 
			{
				alert("Please Enter Rate ...");
				document.forms[0].txtRate.focus();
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
     	function CheckRate(spanChk)
			{
				var patt = /(\d*)\.{1}(\d{0,2})/;
				var donepatt = /^(\d*)\.{1}(\d{2})$/;
				var str = spanChk.value;
				var result;
				if (!str.match(donepatt))
				{
					result = str.match(patt);
					if (result!= null)
					{
						spanChk.value = spanChk.value.replace(/[^\d]/gi,'');
						str = result[1] + '.' + result[2] ;
						spanChk.value = str;
					}
					else
					{
						if (spanChk.value.match(/[^\d]/gi))
						spanChk.value = spanChk.value.replace(/[^\d]/gi,'');
					}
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
                                    <b>Supplier Details</b>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    Supplier Name&nbsp;
                                </td>
                                <td valign="top" align="left">
                                    &nbsp;<asp:Label ID="lblSupplierName" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    Supplier Code&nbsp;
                                </td>
                                <td valign="top" align="left">
                                    &nbsp;<asp:Label ID="lblCode" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    Address&nbsp;
                                </td>
                                <td valign="top" align="left">
                                    &nbsp;<asp:Label ID="lblAddress" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    City&nbsp;
                                </td>
                                <td valign="top" align="left">
                                    &nbsp;<asp:Label ID="lblCity" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    Pin Code&nbsp;
                                </td>
                                <td valign="top" align="left">
                                    &nbsp;<asp:Label ID="lblPinCode" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    State&nbsp;
                                </td>
                                <td valign="top" align="left">
                                    &nbsp;<asp:Label ID="lblState" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    Country&nbsp;
                                </td>
                                <td valign="top" align="left">
                                    &nbsp;<asp:Label ID="lblCountry" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    Phone No.&nbsp;
                                </td>
                                <td valign="top" align="left">
                                    &nbsp;<asp:Label ID="lblPhoneNo" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    Mobile No.&nbsp;
                                </td>
                                <td valign="top" align="left">
                                    &nbsp;<asp:Label ID="lblMobile" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    Email&nbsp;
                                </td>
                                <td valign="top" align="left">
                                    &nbsp;<asp:Label ID="lblEmail" runat="server"></asp:Label>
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
                                                    <b>Product Details</b>
                                                </td>
                                            </tr>
                                            <tr class="tableInnerTr">
                                                <td width="20%" align="right">
                                                    Select Category*&nbsp;
                                                </td>
                                                <td valign="top">
                                                    &nbsp;<asp:DropDownList ID="cmbCategory" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbCategory_SelectedIndexChanged">
                                                    </asp:DropDownList>
                                                    &nbsp;&nbsp;<asp:ImageButton ID="ImgBtnCategory" runat="server" AlternateText="Click For Insert All Product"
                                                        BorderWidth="0px" ImageUrl="../Images/FillResult.gif" OnClientClick="" OnClick="ImgBtnCategory_Click" />
                                                </td>
                                            </tr>
                                            <tr class="tableInnerTr">
                                                <td width="20%" align="right">
                                                    Select Sub Category&nbsp;
                                                </td>
                                                <td valign="top">
                                                    &nbsp;<asp:DropDownList ID="cmbSubCategory" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbSubCategory_SelectedIndexChanged">
                                                        <asp:ListItem Value="0">Select Sub Category</asp:ListItem>
                                                    </asp:DropDownList>
                                                    &nbsp;&nbsp;<asp:ImageButton ID="ImgBtnSubCategory" runat="server" AlternateText="Click For Insert All Product"
                                                        BorderWidth="0px" ImageUrl="../Images/FillResult.gif" OnClientClick="" OnClick="ImgBtnSubCategory_Click" />
                                                </td>
                                            </tr>
                                            <tr class="tableInnerTr">
                                                <td width="20%" align="right">
                                                    Brand&nbsp;
                                                </td>
                                                <td valign="top">
                                                    &nbsp;<asp:DropDownList ID="cmbBrand" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbBrand_SelectedIndexChanged">
                                                        <asp:ListItem Value="0">Select Brand</asp:ListItem>
                                                    </asp:DropDownList>
                                                    &nbsp;&nbsp;<asp:ImageButton ID="ImgBtnBrand" runat="server" AlternateText="Click For Insert All Product"
                                                        BorderWidth="0px" ImageUrl="../Images/FillResult.gif" OnClientClick="" OnClick="ImgBtnBrand_Click" />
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
                                            <tr class="tableInnerTr">
                                                <td valign="middle" align="right">
                                                    Rate&nbsp;
                                                </td>
                                                <td valign="top">
                                                    &nbsp;<asp:TextBox ID="txtRate" runat="server" Width="100px" MaxLength="8" CssClass="numinput"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr class="tableInnerTr">
                                                <td valign="top" align="right">
                                                    Remark&nbsp;
                                                </td>
                                                <td valign="top">
                                                    &nbsp;<asp:TextBox ID="txtRemark" runat="server" TextMode="MultiLine" Rows="3" Width="90%" MaxLength="500"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td class="tableInnerTr" align="center" colspan="2">
                                                    <input id="HdnGridRow" runat="server" name="HdnGridRow" style="width: 8px" type="hidden"
                                                        value="0" />
                                                    <input id="TType" runat="server" name="TType" size="1" style="width: 8px" type="hidden"
                                                        value="a" /><input id="CTId" runat="server" name="CTId" size="1" style="width: 8px"
                                                            type="hidden" value="0" />
                                                    <asp:HiddenField ID="HdnSupplierProductRateId" runat="server" Value="0" />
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
                                                            <asp:TemplateField HeaderImageUrl="..\Images\DELETE.gif" HeaderStyle-HorizontalAlign="Center"
                                                                HeaderStyle-CssClass="DGR_HEADER">
                                                                <ItemStyle HorizontalAlign="center" Width="5%" />
                                                                <ItemTemplate>
                                                                    <asp:ImageButton ID="IMGBtn" runat="server" CommandName="Delete" AlternateText="Click For Delete"
                                                                        ImageUrl="..\Images\DELETEW.gif" BorderWidth="0" CssClass="ShowHand"></asp:ImageButton>
                                                                    <asp:CheckBox ID="chkSupplierProductRateId" runat="server"></asp:CheckBox>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderStyle-CssClass="DGR_HEADER" HeaderImageUrl="../Images/edit_record-Head.gif"
                                                                ItemStyle-Width="20">
                                                                <ItemTemplate>
                                                                    <asp:ImageButton ID="IMGBtn1" runat="server" CommandName="Edit" AlternateText="Click For Edit Record"
                                                                        ImageUrl="../Images/edit_record.gif" CssClass="ShowHand" BorderWidth="0"></asp:ImageButton>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:BoundField DataField="SupplierProductRateId" HeaderText="SupplierProductRateId">
                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="ProductId" HeaderText="ProductId">
                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HeaderText="Category Name" DataField="CategoryName" SortExpression="CategoryName"
                                                                HeaderStyle-CssClass="DGR_HEADER">
                                                                <ItemStyle HorizontalAlign="Left" Width="15%"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HeaderText="Sub Category Name" DataField="SubCategoryName" SortExpression="SubCategoryName"
                                                                HeaderStyle-CssClass="DGR_HEADER">
                                                                <ItemStyle HorizontalAlign="Left" Width="15%"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HeaderText="Brand Name" DataField="BrandName" SortExpression="BrandName"
                                                                HeaderStyle-CssClass="DGR_HEADER">
                                                                <ItemStyle HorizontalAlign="Left" Width="10%"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HeaderText="Product Name" DataField="ProductName" SortExpression="ProductName"
                                                                HeaderStyle-CssClass="DGR_HEADER">
                                                                <ItemStyle HorizontalAlign="Left" Width="25%"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:TemplateField HeaderText="Rate" ItemStyle-HorizontalAlign="Center">
                                                                <HeaderStyle CssClass="DGR_HEADER" />
                                                                <ItemTemplate>
                                                                    <asp:TextBox ID="txtGRate" Width="98%" CssClass="numInput" MaxLength="8" runat="server"
                                                                        Text='<%# String.Format("{0:0.00}",DataBinder.Eval(Container.DataItem, "Rate"))%>'
                                                                        onkeyup="CheckRate(this)">
                                                                    </asp:TextBox>
                                                                </ItemTemplate>
                                                                <ItemStyle HorizontalAlign="Left" Width="10%"></ItemStyle>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Remark" ItemStyle-HorizontalAlign="Center">
                                                                <HeaderStyle CssClass="DGR_HEADER" />
                                                                <ItemTemplate>
                                                                    <asp:TextBox ID="txtGRemark" Width="98%" MaxLength="500" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "Remark")%>'>
                                                                    </asp:TextBox>
                                                                </ItemTemplate>
                                                                <ItemStyle HorizontalAlign="Left" Width="20%"></ItemStyle>
                                                            </asp:TemplateField>
                                                            <asp:BoundField DataField="CategoryId" HeaderText="CategoryId">
                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="SubCategoryId" HeaderText="SubCategoryId">
                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="BrandId" HeaderText="BrandId">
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
