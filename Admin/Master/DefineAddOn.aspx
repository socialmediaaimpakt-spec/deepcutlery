<%@ page language="C#" autoeventwireup="true" inherits="Admin_Master_DefineAddOn, App_Web_defineaddon.aspx.34b57aca" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript">
        function validate() {
            var doc = document.forms[0];
            if (doc.cmbCategory.selectedIndex == 0) {
                alert("Please Select Category.");
                document.forms[0].cmbCategory.focus();
                return false;
            }
            else {
                return true;
            }
        }
        function ValidateAdd() {
            var doc = document.forms[0];
            if (doc.txtParameterTitle.value == "") {
                alert("Please enter Parameter Title.");
                document.forms[0].txtParameterTitle.focus();
                return false;
            }
            if (doc.txtTitleSequence.value == "") {
                alert("Please Enter Title Sequence.");
                document.forms[0].txtTitleSequence.focus();
                return false;
            }
            if (doc.txtParameterName.value == "") {
                alert("Please enter Parameter Name.");
                document.forms[0].txtParameterName.focus();
                return false;
            }
            if (doc.cmbParameterType.selectedIndex == 0) {
                alert("Please Select Parameter Type.");
                document.forms[0].cmbParameterType.focus();
                return false;
            }
            if (doc.txtParameterseq.value == "") {
                alert("Please Enter Parameter Sequence.");
                document.forms[0].txtParameterseq.focus();
                return false;
            }
            if (doc.txtParameterWidth.value == "") {
                alert("Please Enter Parameter Width.");
                document.forms[0].txtParameterWidth.focus();
                return false;
            }
            if (doc.txtParameterLength.value == "") {
                alert("Please Enter Parameter Length.");
                document.forms[0].txtParameterLength.focus();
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
        function OnSelectedIndexChanged() {
            var doc = document.forms[0];
            var elem = document.getElementById("cmbParameterType");
            //alert(elem.options[elem.selectedIndex].value);
            if (elem.options[elem.selectedIndex].value == "TT" || elem.options[elem.selectedIndex].value == "TN") {
                doc.txtParameterValues.disabled = true;
            }
            if (elem.options[elem.selectedIndex].value == "TD") {
                doc.txtParameterValues.disabled = false;
            }
        }
        function clearValues() {
            document.getElementById("txtParameterValues").select();
        }
    </script>

</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('txtParameterTitle').focus();">
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" />
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Always">
        <ContentTemplate>
            <table id="tblMain" cellspacing="0" cellpadding="0" width="99%" align="center">
                <tr>
                    <td valign="top" align="center">
                        <table width="100%" class="tablebg" cellspacing="1" cellpadding="1">
                            <tr>
                                <th colspan="2" align="left">
                                    <font size="2"><b>Manage Parameter </b></font><font size="1">(Field Marks with * are
                                        required)</font>
                                </th>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Category Name*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="30%" colspan="3">
                                    <asp:DropDownList ID="cmbCategory" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbCategory_SelectedIndexChanged">
                                    </asp:DropDownList>
                                    &nbsp;
                                    <asp:ImageButton ID="ImgBtnCategory" runat="server" AlternateText="Click For Refresh"
                                        BorderWidth="0px" ImageUrl="../Images/refresh-icon.gif" />
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Sub Category Name&nbsp;
                                </td>
                                <td class="tableInnerTr" width="30%" colspan="3">
                                    <asp:DropDownList ID="cmbSubCategory" OnSelectedIndexChanged="cmbSubCategory_SelectedIndexChanged"
                                        AutoPostBack="true" runat="server">
                                        <asp:ListItem Value="0">Select Sub Category</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Product Name&nbsp;
                                </td>
                                <td class="tableInnerTr" width="30%" colspan="3">
                                    <asp:DropDownList ID="cmbProduct" runat="server">
                                        <asp:ListItem Value="0">Select Product</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <th colspan="2" align="left">
                                    Add Parameter
                                </th>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Parameter Title*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="30%">
                                    <asp:TextBox ID="txtParameterTitle" runat="server" Width="255px" MaxLength="100"></asp:TextBox>
                                </td>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Title Sequence*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="30%">
                                    <asp:TextBox ID="txtTitleSequence" runat="server" Width="50px" MaxLength="2" CssClass="numInput"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Parameter Name*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="30%" colspan="3">
                                    <asp:TextBox ID="txtParameterName" runat="server" Width="255px" MaxLength="255"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Parameter Type*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="30%">
                                    <asp:DropDownList ID="cmbParameterType" runat="server">
                                        <asp:ListItem Value="0">Select Parameter Type</asp:ListItem>
                                        <asp:ListItem Value="TD">Dropdown List</asp:ListItem>
                                        <asp:ListItem Value="TT">TextBox</asp:ListItem>
                                        <asp:ListItem Value="TN">TextBox(Numeric)</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:HiddenField ID="HdnGridRow" runat="server" />
                                    <asp:HiddenField ID="HdnUpdateAddonId" runat="server" Value="" />
                                    <asp:HiddenField ID="HdnTempAddonDelete" runat="server" />
                                </td>
                                <td class="tableInnerTr" colspan="2">
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Parameter Values&nbsp;
                                </td>
                                <td class="tableInnerTr" colspan="3">
                                    <asp:TextBox ID="txtParameterValues" runat="server" Width="98%" MaxLength="255" Text=""></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Parameter Validation*&nbsp;
                                </td>
                                <td align="left" valign="top" class="tableInnerTr">
                                    <asp:CheckBox ID="chkValidation" runat="server" Text=" Required" Checked="true" CssClass="chkTxt"
                                        AutoPostBack="true" OnCheckedChanged="chkStatus_CheckedChanged" />
                                </td>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Parameter Sequence*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="30%">
                                    <asp:TextBox ID="txtParameterseq" runat="server" Width="50px" MaxLength="2" CssClass="numInput"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Parameter Width*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="30%">
                                    <asp:TextBox ID="txtParameterWidth" runat="server" Width="50px" MaxLength="4" CssClass="numInput"></asp:TextBox>
                                </td>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Parameter Max-length*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="30%">
                                    <asp:TextBox ID="txtParameterLength" runat="server" Width="50px" MaxLength="4" CssClass="numInput"></asp:TextBox>
                                </td>
                            </tr>
                               <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Description&nbsp;
                                </td>
                                <td class="tableInnerTr" colspan="3">
                                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="4" Width="98%" MaxLength="999" Text=""></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" align="center" colspan="4">
                                    <asp:Button ID="BtnSAdd" runat="server" CssClass="submit" Height="25px" Width="80px"
                                        Text="Add" BorderWidth="0px" OnClick="BtnSAdd_Click"></asp:Button>&nbsp;
                                    <asp:Button ID="BtnReset" runat="server" CssClass="submit" Height="25px" Width="80px"
                                        Text="Reset" BorderWidth="0px" OnClick="BtnReset_Click"></asp:Button>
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
                                <asp:Panel ID="PanelSearchEntry" runat="server" Visible="False" Width="100%">
                                    <table class="tablebg" id="Table1" cellspacing="1" cellpadding="1" width="100%" border="0">
                                        <tr>
                                            <td align="center" style="height: 15px">
                                                <font size="2"><b>Manage Existing Parameter
                                                    <asp:Label ID="lblRecCount" runat="server" CssClass="MSGRecCount"></asp:Label>
                                                </b></font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="tableInnerTr" align="center">
                                                <asp:Panel ID="pnlGrid" runat="server" Width="100%" Height="200px" ScrollBars="Auto">
                                                    <asp:GridView ID="GVParameter" Width="100%" runat="server" CellPadding="0" CellSpacing="0"
                                                        AllowSorting="True" AutoGenerateColumns="False" AlternatingRowStyle-CssClass="DGR_ALTERNATE"
                                                        RowStyle-CssClass="DGR_ITEM" HeaderStyle-CssClass="DGR_HEADER" AllowPaging="false"
                                                        OnRowDeleting="DeleteAddon" OnRowEditing="EditAddOn" OnPageIndexChanging="ChangePage"
                                                        OnSorting="SortRecords" OnRowDataBound="ItemDataBound">
                                                        <Columns>
                                                            <asp:TemplateField HeaderStyle-CssClass="DGR_HEADER">
                                                                <HeaderTemplate>
                                                                    <asp:ImageButton ID="IMGBtn" runat="server" AlternateText="Click For Delete" ImageUrl="..\Images\DELETEW.gif"
                                                                        BorderWidth="0"></asp:ImageButton>
                                                                </HeaderTemplate>
                                                                <ItemTemplate>
                                                                    <asp:ImageButton CssClass="ShowHand" ID="IMGBtn" runat="server" CommandName="Delete"
                                                                        AlternateText="Click For Delete" ImageUrl="..\Images\DELETEW.gif" BorderWidth="0">
                                                                    </asp:ImageButton>
                                                                </ItemTemplate>
                                                                <ItemStyle HorizontalAlign="Center" Width="2%" />
                                                                <HeaderStyle HorizontalAlign="Center" Width="2%" />
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderStyle-CssClass="DGR_HEADER" HeaderImageUrl="../Images/edit_record-Head.gif"
                                                                ItemStyle-Width="20">
                                                                <ItemTemplate>
                                                                    <asp:ImageButton CssClass="ShowHand" ID="IMGBtn1" runat="server" CommandName="Edit"
                                                                        AlternateText="Click For Edit Record" ImageUrl="../Images/edit_record.gif" BorderWidth="0">
                                                                    </asp:ImageButton>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:BoundField DataField="AddonTemplateId" HeaderText="Parameter Name" SortExpression="AddonTemplateId"
                                                                ReadOnly="True">
                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="AddonId" HeaderText="AddonId" SortExpression="AddonId"
                                                                ReadOnly="True">
                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="AddonTitle" HeaderText="Parameter Title" SortExpression="AddonTitle"
                                                                ReadOnly="True" ItemStyle-Width="15%"></asp:BoundField>
                                                            <asp:BoundField DataField="TitleSequence" HeaderText="Title Sequence" SortExpression="TitleSequence"
                                                                ReadOnly="True" ItemStyle-Width="10%"></asp:BoundField>
                                                            <asp:BoundField DataField="AddonLabel" HeaderText="Parameter Name" SortExpression="AddonLabel"
                                                                ReadOnly="True" ItemStyle-Width="15%"></asp:BoundField>
                                                            <asp:BoundField DataField="AddonDataType" HeaderText="Parameter Type" SortExpression="AddonDataType"
                                                                ReadOnly="True" ItemStyle-Width="10%"></asp:BoundField>
                                                            <asp:BoundField DataField="AddonValidation" HeaderText="Parameter Validation" SortExpression="AddonValidation"
                                                                ReadOnly="True" ItemStyle-Width="10%"></asp:BoundField>
                                                            <asp:BoundField DataField="AddonWidth" HeaderText="Parameter Width" SortExpression="AddonWidth"
                                                                ReadOnly="True" ItemStyle-Width="10%"></asp:BoundField>
                                                            <asp:BoundField DataField="AddonMaxLength" HeaderText="Parameter MaxLength" SortExpression="AddonMaxLength"
                                                                ReadOnly="True" ItemStyle-Width="10%"></asp:BoundField>
                                                            <asp:BoundField DataField="AddonValue" HeaderText="Parameter Values" SortExpression="AddonValue"
                                                                ReadOnly="True" ItemStyle-Width="10%"></asp:BoundField>
                                                            <asp:BoundField DataField="AddonOnNo" HeaderText="Sequence" SortExpression="AddonOnNo"
                                                                ReadOnly="True" ItemStyle-Width="10%"></asp:BoundField>
                                                            <asp:BoundField DataField="OldAddonOnNo" HeaderText="OldAddonOnNo" SortExpression="OldAddonOnNo"
                                                                ReadOnly="True">
                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                            </asp:BoundField>
                                                        </Columns>
                                                        <RowStyle CssClass="DGR_ITEM" />
                                                        <HeaderStyle CssClass="DGR_HEADER" />
                                                        <AlternatingRowStyle CssClass="DGR_ALTERNATE" />
                                                        <PagerStyle CssClass="DGR_PAGER"></PagerStyle>
                                                        <PagerSettings Position="TopAndBottom" />
                                                    </asp:GridView>
                                                </asp:Panel>
                                            </td>
                                        </tr>
                                    </table>
                                    <table class="tablebg" id="tbldelete" cellspacing="1" cellpadding="1" width="100%"
                                        border="0">
                                        <tr>
                                            <td class="tableInnerTr" align="center">
                                                <asp:HiddenField ID="HdnAddonOnNo" Value="0" runat="server" />
                                                <asp:HiddenField ID="HdnAddonId" Value="0" runat="server" />
                                                &nbsp;
                                            </td>
                                        </tr>
                                    </table>
                                </asp:Panel>
                            </ContentTemplate>
                            <Triggers>
                                <asp:AsyncPostBackTrigger ControlID="BtnSubmit" EventName="Click" />
                            </Triggers>
                        </asp:UpdatePanel>
                        <table>
                            <tr>
                                <td>
                                    <asp:Button ID="BtnSubmit" runat="server" CssClass="submit" Height="25px" Width="80px"
                                        Text="Save" BorderWidth="0px" OnClick="BtnSubmit_Click"></asp:Button>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </ContentTemplate>
    </asp:UpdatePanel>
    <asp:HiddenField ID="HdnAddOnLabel" Value="" runat="server" />
    <asp:HiddenField ID="HdnAddOnAllValue" Value="" runat="server" />
    </form>
</body>
</html>
