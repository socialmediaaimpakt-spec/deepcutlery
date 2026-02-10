<%@ page language="C#" autoeventwireup="true" inherits="AssociatedProductManage1, App_Web_associatedproductmanage1.aspx.34b57aca" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit.HTMLEditor"
    TagPrefix="HTMLEditor" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">
    <link href="../Include/zcCalendar.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript">
        function validate()
        {

            var i = 0;
            var doc = document.forms[0];
            if (doc.cmbCategory.selectedIndex == 0)
            {
                alert("Please Select Category...");
                document.forms[0].cmbCategory.focus();
                return false;
            }
            if (doc.cmbProduct.selectedIndex == 0)
            {
                alert("Please Select Product...");
                document.forms[0].cmbProduct.focus();
                return false;
            }
            else
            {
                return true;
            }
        }
    </script>

</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0">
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
                                    Select Category*&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:DropDownList ID="cmbCategory" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbCategory_SelectedIndexChanged">
                                    </asp:DropDownList>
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
                                    <asp:HiddenField runat="server" ID="hdnAssocProductId" Value="" />
                                </td>
                            </tr>
                            <tr valign="top" class="tableInnerTr">
                                <td valign="top" class="heading2" colspan="2" align="center">
                                    <asp:Button ID="btnSearch" CssClass="submit" Text="Search" runat="server" OnClick="btnSearch_Click" />
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td colspan="2">
                                    <asp:Panel ID="pnlProductMain" runat="server" Width="100%" Visible="false" ScrollBars="Auto">
                                        <table class="tablebg" id="Table3" runat="server" width="100%" border="0" valign="top"
                                            cellpadding="0" cellspacing="0">
                                            <tr valign="top" class="tableInnerTr">
                                                <td valign="top">
                                                    <asp:Panel ID="pnlProduct" runat="server" Width="100%" Height="250px" ScrollBars="Auto">
                                                        <asp:GridView ID="GVProduct" Width="100%" runat="server" CellPadding="0" CellSpacing="0"
                                                            AllowSorting="True" AutoGenerateColumns="False" AlternatingRowStyle-CssClass="DGR_ALTERNATE"
                                                            RowStyle-CssClass="DGR_ITEM" AllowPaging="true" OnPageIndexChanging="ChangePage"
                                                            HeaderStyle-CssClass="DGR_HEADER">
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
                                                                <asp:BoundField DataField="ProductId" HeaderText="ProductId">
                                                                    <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                    <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="ProductName" HeaderText="Product"></asp:BoundField>
                                                            </Columns>
                                                            <RowStyle CssClass="DGR_ITEM" />
                                                            <HeaderStyle CssClass="DGR_HEADER" />
                                                            <AlternatingRowStyle CssClass="DGR_ALTERNATE" />
                                                            <PagerSettings Position="TopAndBottom" />
                                                        </asp:GridView>
                                                    </asp:Panel>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td class="tableInnerTr" align="center">
                                                    <br />
                                                </td>
                                            </tr>
                                            <tr>
                                                <td class="tableInnerTr" align="center">
                                                    <asp:Button ID="BtnUpdate" runat="server" CssClass="submit" Width="80px" Height="25px"
                                                        Text="Save" BorderWidth="0px" OnClick="BtnUpdate_Click"></asp:Button>
                                                </td>
                                            </tr>
                                        </table>
                                    </asp:Panel>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </ContentTemplate>
    </asp:UpdatePanel>
    </form>
</body>
</html>
