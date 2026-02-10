<%@ page language="C#" autoeventwireup="true" inherits="Master_ProductSubCat, App_Web_productsubcat.aspx.34b57aca" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit.HTMLEditor"
    TagPrefix="HTMLEditor" %>
<%--<%@ Register TagPrefix="FTB" Namespace="FreeTextBoxControls" Assembly="FreeTextBox" %>--%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" >
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
    </asp:ToolkitScriptManager>
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Always">
        <ContentTemplate>
            <table id="tblMain" cellspacing="0" cellpadding="0" width="100%" align="center">
                <tr>
                    <td valign="top" align="center">
                        <table class="tablebg" id="tblProduct" cellspacing="1" cellpadding="1" width="99%"
                            align="center" border="0">
                            <tr>
                                <td class="tablebg" colspan="2">
                                    <b>Product Details</b>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    <b>Category</b>&nbsp;
                                </td>
                                <td valign="top" align="left">
                                    &nbsp;<asp:Label ID="lblCategory" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    <b>Sub Category</b>&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:Label ID="lblSubCategory" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    <b>Brand Name</b>&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:Label ID="lblBrand" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    <b>Product Name</b>&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:Label ID="lblProduct" runat="server"></asp:Label>
                                    &nbsp;&nbsp;<asp:Label ID="lblCode" runat="server"></asp:Label>
                                    &nbsp;<asp:Label ID="lblUnit" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    <b>Price</b>&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:Label ID="lblPrice" runat="server"></asp:Label>
                                    &nbsp;<asp:Label ID="lblCurrency" runat="server"></asp:Label>
                                </td>
                            </tr>
                        </table>
                        <table class="tablebg" id="Table1" cellspacing="1" cellpadding="1" width="99%" border="0">
                            <tr>
                                <td class="GRIDTITLE" align="center" style="height: 15px">
                                    <font size="2">&nbsp;<strong>[Records
                                            Found :<asp:Label ID="lblRecCount" runat="server" CssClass="MSGRecCount"></asp:Label>]</strong>
                                    </font>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" align="center">
                                    <asp:Panel ID="pnlCatSubCat" runat="server" Width="100%" Height="200px" ScrollBars="Auto">
                                        <asp:GridView ID="GVCatSubCat" Width="100%" runat="server" CellPadding="0" CellSpacing="0"
                                            AllowSorting="True" AutoGenerateColumns="False" AlternatingRowStyle-CssClass="DGR_ALTERNATE"
                                            RowStyle-CssClass="DGR_ITEM" HeaderStyle-CssClass="DGR_HEADER" AllowPaging="false"
                                            OnSorting="SortRecords" OnRowDataBound="ItemDataBound">
                                            <Columns>
                                                <asp:TemplateField HeaderStyle-CssClass="DGR_HEADER">
                                                    <HeaderTemplate>
                                                        <asp:CheckBox ID="chkAll" onclick="javascript:SelectGRIDCheckBox(this);" runat="server"
                                                            AutoPostBack="false" ToolTip="Select/Deselect All"></asp:CheckBox>
                                                    </HeaderTemplate>
                                                    <ItemTemplate>
                                                        <asp:CheckBox ID="chkCatSubCatId" runat="server"></asp:CheckBox>
                                                    </ItemTemplate>
                                                    <ItemStyle HorizontalAlign="Center" />
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                </asp:TemplateField>
                                                <asp:BoundField DataField="SubCategoryId" HeaderText="SubCategoryId">
                                                    <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                    <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                </asp:BoundField>
                                                <asp:BoundField DataField="CategoryName" HeaderText="Category Name" SortExpression="CategoryName"
                                                    ReadOnly="True" ItemStyle-Width="50%"></asp:BoundField>
                                                <asp:BoundField DataField="SubCategoryName" HeaderText="SubCategory Name" SortExpression="SubCategoryName"
                                                    ReadOnly="True" ItemStyle-Width="50%" ItemStyle-HorizontalAlign="Left"></asp:BoundField>
                                            </Columns>
                                            <RowStyle CssClass="DGR_ITEM" />
                                            <HeaderStyle CssClass="DGR_HEADER" />
                                            <AlternatingRowStyle CssClass="DGR_ALTERNATE" />
                                        </asp:GridView>
                                    </asp:Panel>
                                </td>
                            </tr>
                        </table>
                        <table class="tablebg" id="tblUpdate" cellspacing="1" cellpadding="1" width="100%"
                            border="0">
                            <tr>
                                <td class="tableInnerTr" align="center">
                                    <asp:Button ID="BtnUpdate" runat="server" BorderWidth="0px" CssClass="submit" Height="26px"
                                        Text="Update" Width="80px" OnClick="BtnUpdate_Click" />
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </ContentTemplate>
    </asp:UpdatePanel>
    <asp:HiddenField ID="HdnAddOnCatSubCat" runat="server"  Value=""/>
    </form>
</body>
</html>
