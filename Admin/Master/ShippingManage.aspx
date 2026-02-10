<%@ page language="C#" autoeventwireup="true" inherits="ShippingManage, App_Web_shippingmanage.aspx.34b57aca" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit.HTMLEditor"
    TagPrefix="HTMLEditor" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript">
        function validate() {
            var doc = document.forms[0];

            if (doc.cmbShippingType.selectedIndex == 0) {
                alert("Please Select Shipping Type...");
                document.forms[0].cmbShippingType.focus();
                return false;
            }
            if (doc.cmbCountry.selectedIndex == 0 ) {
                alert("Please Select Country ...");
                document.forms[0].cmbCountry.focus();
                return false;
            }
            if (doc.cmbCountry.selectedIndex == 0 && doc.cmbCity.selectedIndex == 0) {
                alert("Please Select City...");
                document.forms[0].cmbCity.focus();
                return false;
            }

            if (Trim(doc.HdnGridRow.value) == "" || Trim(doc.HdnGridRow.value) == "0") {
                alert("Please Enter Atleast One Shipping Details...");
                document.forms[0].BtnAdd.focus()
                return false;
            }
            else {
                return true;
            }
        }
        function validateDetails() {
            var doc = document.forms[0];

            if (doc.txtFromWeight.value == "") {
                alert("Please Enter From Weight Value...");
                document.forms[0].txtFromWeight.focus();
                return false;
            }
            if (doc.txtToWeight.value == "") {
                alert("Please Enter To Weight Value...");
                document.forms[0].txtToWeight.focus();
                return false;
            }
            if (parseFloat(doc.txtFromWeight.value) >= parseFloat(doc.txtToWeight.value)) {
                alert("From Weight Value should be less then  To Weight Value...");
                document.forms[0].txtToWeight.focus();
                return false;
            }
            if (doc.txtRate.value == "" || Trim(doc.txtRate.value) == "0") {
                alert("Please Enter Rate...");
                document.forms[0].txtRate.focus();
                return false;
            }

            else {
                return true;
            }
        }
        function PressEnterKey() {
            if (event.keyCode == 13) {
                event.cancelBubble = true;
                event.returnValue = false;
                document.forms[0].BtnSubmit.click();
            }
        } 
    </script>

</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('cmbShippingType').focus();">
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
    </asp:ToolkitScriptManager>
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Always">
        <ContentTemplate>
            <table id="tblMain" cellspacing="0" cellpadding="0" width="99%" align="center">
                <tr>
                    <td valign="top" align="center">
                        <table class="tablebg" id="tblProduct" cellspacing="1" cellpadding="1" width="99%"
                            align="center" border="0">
                            <tr>
                                <td class="tablebg" colspan="2">
                                    <b>Shipping Details</b>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    <b>Shipping Type*</b>&nbsp;
                                </td>
                                <td valign="top" align="left">
                                    &nbsp;<asp:DropDownList ID="cmbShippingType" runat="server">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    <b>Country*</b>&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:DropDownList ID="cmbCountry" runat="server" AutoPostBack="True" 
                                        onselectedindexchanged="cmbCountry_SelectedIndexChanged">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    <b>City</b>&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:DropDownList ID="cmbCity" runat="server">
                                    </asp:DropDownList>
                                    &nbsp;&nbsp;
                                    <asp:Button ID="btnCityPopulateAll" runat="server"  
                                        Text="Populate All" onclick="btnCityPopulateAll_Click" />
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    <b>Pin Code</b>&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:TextBox ID="txtPinCode" runat="server" MaxLength="70"></asp:TextBox>
                                </td>
                            </tr>
                        </table>
                        <table class="tablebg" id="tblClassification2" cellspacing="1" cellpadding="1" width="99%"
                            align="center" border="0">
                            <tr class="tableInnerTr">
                                <td colspan="4">
                                    <asp:Panel ID="Panel2" runat="server" CssClass="collapsePanelHeader" Height="30px"
                                        Style="cursor: pointer;">
                                        <div style="padding: 5px; cursor: pointer; vertical-align: middle;">
                                            <div style="float: left; margin-left: 20px;">
                                                <asp:Label ID="Label1" runat="server">(Show Details...)</asp:Label>
                                            </div>
                                            <div style="float: right; vertical-align: middle;">
                                                <asp:ImageButton ID="Image1" runat="server" ImageUrl="../Images/expand_blue.jpg"
                                                    AlternateText="(Show Details...)" />
                                            </div>
                                        </div>
                                    </asp:Panel>
                                    <asp:Panel ID="Panel1" runat="server" CssClass="collapsePanel" Height="0">
                                        <br />
                                        <HTMLEditor:Editor runat="server" ID="txtDetails" Height="300px" AutoFocus="true"
                                            Width="100%" />
                                        <%--<FTB:FreeTextBox ID="txtDetails" runat="Server" Text="" Width="100%" Height="150px"
                                            EnableHtmlMode="False" />--%></asp:Panel>
                                    <asp:CollapsiblePanelExtender ID="cpe" runat="Server" TargetControlID="Panel1" CollapsedSize="5"
                                        ExpandedSize="0" ExpandControlID="Panel2" CollapseControlID="Panel2" AutoCollapse="false"
                                        AutoExpand="false" TextLabelID="Label1" Collapsed="true" ImageControlID="Image1"
                                        SuppressPostBack="true" ExpandedText="(Hide Shipping Terms & Condition Details...)"
                                        CollapsedText="(Show Shipping Terms & Condition Details...)" ExpandedImage="../Images/collapse_blue.jpg"
                                        CollapsedImage="../Images/expand_blue.jpg">
                                    </asp:CollapsiblePanelExtender>
                                </td>
                            </tr>
                            <tr>
                                <td class="tablebg" colspan="4">
                                    <b>Shipping Details</b>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="6%" align="right">
                                    <b>From Weight* (Kgs)</b>
                                </td>
                                <td width="10%">
                                    &nbsp;<asp:TextBox ID="txtFromWeight" runat="server" CssClass="numInput" MaxLength="10"
                                        Width="107px"></asp:TextBox>
                                </td>
                                <td width="6%" align="right">
                                    <b>To Weight* (Kgs)</b>
                                </td>
                                <td width="10%">
                                    &nbsp;<asp:TextBox ID="txtToWeight" runat="server" CssClass="numInput" MaxLength="10"
                                        Width="107px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="6%" align="right">
                                    <b>Rate*</b>
                                </td>
                                <td width="10%" colspan="3">
                                    &nbsp;<asp:TextBox ID="txtRate" runat="server" CssClass="numInput" MaxLength="10"
                                        Width="107px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" align="center" colspan="4">
                                    <asp:HiddenField ID="HdnUpdateShippingId" runat="server" Value="0" />
                                    <asp:HiddenField ID="HdnGridRow" runat="server" />
                                    <input id="TType" runat="server" name="TType" size="1" style="width: 8px" type="hidden"
                                        value="a" />
                                    <input id="CTId" runat="server" name="CTId" size="1" style="width: 8px" type="hidden"
                                        value="0" />
                                    <asp:Button ID="BtnAdd" runat="server" CssClass="submit" Height="25px" Width="80px"
                                        Text="Add" BorderWidth="0px" OnClick="BtnAdd_Click"></asp:Button>&nbsp;
                                </td>
                            </tr>
                        </table>
                        <br />
                        <asp:UpdateProgress runat="server" ID="UpdatePanelProgress" DynamicLayout="true">
                            <ProgressTemplate>
                                <img id="ImgWait" runat="Server" src="../Images/wait.gif" alt="" />
                                Please Wait...
                            </ProgressTemplate>
                        </asp:UpdateProgress>
                        <asp:UpdatePanel ID="UpdatePanelSearchEntry" runat="server" UpdateMode="Conditional">
                            <ContentTemplate>
                                <asp:Panel ID="PanelSearchEntry" runat="server" Width="100%">
                                    <table class="tablebg" id="Table1" cellspacing="1" cellpadding="1" width="99%" border="0">
                                        <tr>
                                            <td class="GRIDTITLE" align="center" style="height: 15px">
                                                <font size="2"><b>Manage Existing Shipping Details </b>&nbsp;<strong>[Records Found
                                                    :<asp:Label ID="lblRecCount" runat="server" CssClass="MSGRecCount"></asp:Label>]</strong>
                                                </font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="tableInnerTr" align="center">
                                                <asp:Panel ID="pnlShipping" runat="server" Width="100%" Height="200px" ScrollBars="Auto">
                                                    <asp:GridView ID="GVShipping" Width="100%" runat="server" CellPadding="0" CellSpacing="0"
                                                        AllowSorting="True" AutoGenerateColumns="False" AlternatingRowStyle-CssClass="DGR_ALTERNATE"
                                                        RowStyle-CssClass="DGR_ITEM" HeaderStyle-CssClass="DGR_HEADER" AllowPaging="false"
                                                        OnRowEditing="GVShipping_Edit" OnRowDeleting="GVShipping_Delete">
                                                        <Columns>
                                                            <asp:TemplateField HeaderImageUrl="../Images/DELETE.gif" HeaderStyle-HorizontalAlign="Center"
                                                                HeaderStyle-CssClass="DGR_HEADER" ItemStyle-Width="2%">
                                                                <ItemTemplate>
                                                                    <asp:ImageButton ID="IMGBtn" runat="server" CommandName="Delete" ToolTip="Click For Delete"
                                                                        ImageUrl="../Images/DELETEW.GIF" BorderWidth="0"></asp:ImageButton>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderStyle-CssClass="DGR_HEADER" HeaderImageUrl="../Images/edit_record-Head.gif" 
                                                                ItemStyle-Width="2%"> 
                                                                <ItemTemplate>
                                                                    <asp:ImageButton ID="IMGBtn1" runat="server" CommandName="Edit" ToolTip="Click For Edit Record"
                                                                        ImageUrl="../Images/Edit1.gif" CssClass="ShowHand" BorderWidth="0"></asp:ImageButton>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:BoundField DataField="ShippingDetailsId" HeaderText="ShippingDetailsId">
                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HeaderText="From Weight" DataField="FromWeight" HeaderStyle-CssClass="DGR_HEADER"
                                                                HeaderStyle-Width="30%">
                                                                <ItemStyle HorizontalAlign="Center" Width="25%"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HeaderText="To Weight" DataField="ToWeight" HeaderStyle-CssClass="DGR_HEADER"
                                                                HeaderStyle-Width="30%">
                                                                <ItemStyle HorizontalAlign="Center" Width="25%"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HeaderText="Rate" DataField="Rate" HeaderStyle-CssClass="DGR_HEADER"
                                                                HeaderStyle-Width="30%">
                                                                <ItemStyle HorizontalAlign="Center" Width="25%"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="ShippingTypeId" HeaderText="ShippingTypeId">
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
                                    </table>
                                    <table class="tablebg" id="tbldelete" cellspacing="1" cellpadding="1" width="100%"
                                        border="0">
                                        <tr>
                                            <td class="tableInnerTr" align="center">
                                                <asp:Button ID="BtnSaveAs" runat="server" BorderWidth="0px" CssClass="submit " Height="25px"
                                                    OnClick="BtnSaveAs_Click" Text="Save As" Width="80px" />
                                                &nbsp;<asp:Button ID="BtnSubmit" runat="server" BorderWidth="0px" CssClass="submit"
                                                    Height="26px" Text="Save" Width="80px" OnClick="BtnSubmit_Click" />&nbsp;
                                                <asp:Button ID="BtnReset" runat="server" BorderWidth="0px" CssClass="submit" Height="25px"
                                                    OnClick="BtnReset_Click" Text="Reset" Width="80px" />
                                            </td>
                                        </tr>
                                    </table>
                                </asp:Panel>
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
