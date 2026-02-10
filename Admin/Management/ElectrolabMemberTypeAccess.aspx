<%@ page language="C#" autoeventwireup="true" inherits="Admin_Management_ElectrolabMemberTypeAccess, App_Web_electrolabmembertypeaccess.aspx.ae4f2567" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script>
        function ClearSearchText() {
            var doc = document.forms[0];
            if (doc.ddlSearch.selectedIndex == 0) {
                doc.txtSearch.value = "";
            }
        }

        function CheckAllCells(Checkbox, rowno) {
            var GvMemberType = document.getElementById("<%=GvMemberType.ClientID %>");
            for (i = 1; i < GvMemberType.rows.length; i++) {
                for (j = 0; j < GvMemberType.rows[i].cells[rowno].children.length; j++) {
                    if (GvMemberType.rows[i].cells[rowno].children[j].type == "checkbox")
                    { GvMemberType.rows[i].cells[rowno].children[j].checked = Checkbox.checked; }
                }
                //GvMemberType.rows[i].cells[rowno].getElementsByTagName("INPUT")[0].checked = Checkbox.checked;
            }
        }
    </script>

</head>
<body>
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager runat="Server" EnablePartialRendering="true" ID="ScriptManager1" />
    <div>
        <table class="tablebg" id="tblSearch" cellspacing="1" cellpadding="1" width="99%">
            <tr class="tablebg">
                <td>
                    Member Type Access
                </td>
            </tr>
            <tr class="tableInnerTr">
                <td>
                    <table style="width: 80%;" align="center" cellspacing="1" cellpadding="1">
                        <tr>
                            <td width="10%">
                                Filter
                            </td>
                            <td width="15%">
                                <asp:DropDownList ID="ddlSearch" runat="server" onchange="ClearSearchText();">
                                    <asp:ListItem Value="Select" Selected="True">Select</asp:ListItem>
                                    <asp:ListItem Value="MemberName">Member Name</asp:ListItem>
                                    <asp:ListItem Value="CityName">City Name</asp:ListItem>
                                    <asp:ListItem Value="StateName">State Name</asp:ListItem>
                                    <asp:ListItem Value="CountryName">Country Name</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                            <td style="text-align: left" width="30%">
                                <asp:TextBox ID="txtSearch" Width="90%" runat="server"></asp:TextBox>
                            </td>
                            <td style="text-align: center">
                                <asp:Button ID="btnSearch" runat="server" Text="SEARCH" OnClick="btnSearch_Click" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr class="tableInnerTr">
                <td align="center">
                    <asp:CheckBox ID="chkAll" onclick="javascript:SelectAllCheckboxes(this);" runat="server"
                        AutoPostBack="false" ToolTip="Select/Deselect All"></asp:CheckBox>
                    <strong>Select / Deselect All</strong>
                </td>
            </tr>
            <tr class="tableInnerTr">
                <td>
                    <asp:UpdatePanel ID="UpdatePanelSearchEntry" runat="server" UpdateMode="Conditional">
                        <ContentTemplate>
                            <asp:Panel ID="pnlSearchEntry" runat="server" Height="350px" ScrollBars="Auto" Width="95%">
                                <asp:GridView ID="GvMemberType" runat="server" AutoGenerateColumns="False" Width="98%"
                                    OnSorting="SortRecords" EmptyDataText="No Data To Display" AllowSorting="True"
                                    PageSize="20" AllowPaging="true" OnRowDataBound="ItemDataBound" OnPageIndexChanging="ChangePage">
                                    <Columns>
                                        <asp:BoundField HeaderText="Member Name" DataField="MemberName" SortExpression="MemberName">
                                        </asp:BoundField>
                                        <asp:BoundField HeaderText="Email" DataField="EmailAddress" SortExpression="EmailAddress">
                                        </asp:BoundField>
                                        <asp:BoundField HeaderText="Mobile No." DataField="MobileNo" SortExpression="MobileNo">
                                        </asp:BoundField>
                                        <asp:BoundField HeaderText="Country" DataField="CountryName" SortExpression="CountryName">
                                        </asp:BoundField>
                                        <asp:BoundField HeaderText="State" DataField="StateName" SortExpression="StateName">
                                        </asp:BoundField>
                                        <asp:BoundField HeaderText="City" DataField="CityName" SortExpression="CityName">
                                        </asp:BoundField>
                                        <asp:TemplateField>
                                            <HeaderTemplate>
                                                News Letter
                                                <asp:CheckBox ID="chkNewsLetterALL" runat="server" onclick="CheckAllCells(this,6);">
                                                </asp:CheckBox></HeaderTemplate>
                                            <ItemTemplate>
                                                <asp:HiddenField runat="server" ID="hdnMemberid" Value='<%#Eval("MemberId") %>' />
                                                <asp:HiddenField runat="server" ID="hdnNewsLetterAccess" Value='<%#Eval("NewsLetterAccess") %>' />
                                                <asp:CheckBox ID="chkNewsLetter" runat="server"></asp:CheckBox>
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Center" />
                                        </asp:TemplateField>
                                        <asp:TemplateField>
                                            <HeaderTemplate>
                                                Manual
                                                <asp:CheckBox ID="chkManualALL" runat="server" onclick="CheckAllCells(this,7);">
                                                </asp:CheckBox></HeaderTemplate>
                                            <ItemTemplate>
                                                <asp:HiddenField runat="server" ID="hdnManualAccess" Value='<%#Eval("ManualAccess") %>' />
                                                <asp:CheckBox ID="chkManual" runat="server"></asp:CheckBox>
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Center" />
                                        </asp:TemplateField>
                                        <asp:TemplateField>
                                            <HeaderTemplate>
                                                Presentation
                                                <asp:CheckBox ID="chkPresentationALL" runat="server" onclick="CheckAllCells(this,8);">
                                                </asp:CheckBox></HeaderTemplate>
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkPresentation" runat="server"></asp:CheckBox>
                                                <asp:HiddenField runat="server" ID="hdnPresentationAccess" Value='<%#Eval("PresentationAccess") %>' />
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Center" />
                                        </asp:TemplateField>
                                        <asp:TemplateField>
                                            <HeaderTemplate>
                                                Article
                                                <asp:CheckBox ID="chkArticleALL" runat="server" onclick="CheckAllCells(this,9);">
                                                </asp:CheckBox></HeaderTemplate>
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkArticle" runat="server"></asp:CheckBox>
                                                <asp:HiddenField runat="server" ID="hdnArticleAccess" Value='<%#Eval("ArticleAccess") %>' />
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Center" />
                                        </asp:TemplateField>
                                        <asp:TemplateField>
                                            <HeaderTemplate>
                                                Status
                                                <asp:CheckBox ID="chkStatusALL" runat="server" onclick="CheckAllCells(this,10);">
                                                </asp:CheckBox></HeaderTemplate>
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkMemberStatus" runat="server"></asp:CheckBox>
                                                <asp:HiddenField runat="server" ID="hdnMemberStatus" Value='<%#Eval("MemberStatus") %>' />
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Center" />
                                        </asp:TemplateField>
                                    </Columns>
                                    <RowStyle CssClass="DGR_ITEM" />
                                    <HeaderStyle CssClass="DGR_HEADER" />
                                    <AlternatingRowStyle CssClass="DGR_ALTERNATE" />
                                    <PagerStyle CssClass="DGR_PAGER"></PagerStyle>
                                    <PagerSettings Position="TopAndBottom" Mode="NumericFirstLast" />
                                </asp:GridView>
                            </asp:Panel>
                        </ContentTemplate>
                        <Triggers>
                            <asp:AsyncPostBackTrigger ControlID="btnSearch" EventName="Click" />
                        </Triggers>
                    </asp:UpdatePanel>
                </td>
            </tr>
            <tr class="tableInnerTr">
                <td style="height: 5px;">
                </td>
            </tr>
            <tr class="tableInnerTr" align="center">
                <td>
                    <asp:Button ID="btnSave" runat="server" Text="SAVE" OnClick="btnSave_Click" />
                </td>
            </tr>
        </table>
    </div>
    </form>
</body>
</html>
