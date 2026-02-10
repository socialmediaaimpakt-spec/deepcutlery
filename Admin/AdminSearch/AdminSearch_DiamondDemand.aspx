<%@ page language="C#" autoeventwireup="true" enableeventvalidation="false" inherits="Admin_AdminSearch_DiamondDemand, App_Web_adminsearch_diamonddemand.aspx.7ef3e6ab" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">
    <link href="../Include/zcCalendar.css" type="text/css" rel="stylesheet">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />

    <script language="javascript" type="text/javascript">
        function validateSearch() {
            var doc = document.forms[0];
            if (doc.cmbSearch.selectedIndex != 0) {
                if (Trim(doc.txtSearch.value) == "") {
                    alert("Please Enter Search Criteria...");
                    document.forms[0].txtSearch.focus()
                    return false;
                }
            }
            else {
                return true;
            }
        }
        function ClearSearchText() {
            var doc = document.forms[0];
            if (doc.cmbSearch.selectedIndex == 0) {
                doc.txtSearch.value = "";
            }
        }
        function PressEnterKey() {
            if (event.keyCode == 13) {
                event.cancelBubble = true;
                event.returnValue = false;
                document.forms[0].BtnSearch.click();
            }
        }
        function OpenPopup(id) {
            alert(id);
        }
        function AdminMemberDetails(MID) {
            var url;

            url = "AdminMemberDetails.aspx?Type=M&MType=L&MID=" + MID
            window.open(url, 'win', 'height=650,width=900,resizable=no,scrollbars=yes,status=yes,top=10,left=10');
        }
        function MemberDetails(MID, GenderType, MType, DOB) {
            var url;
            // url = "MemberDetails.aspx?Type=M&Gender=Y&MID=" + MID

            url = "MemberDetails.aspx?Type=" + MType + "&Gender=" + GenderType + "&MID=" + MID + "&DOB=" + DOB
            window.open(url, 'win', 'height=400,width=700,resizable=no,scrollbars=yes,status=yes,top=10,left=10');
        }
        function MatrimonialDetails(MID) {
            var url;
            // url = "MemberDetails.aspx?Type=M&Gender=Y&MID=" + MID

            url = "http://shrivadnagaranagar.org/Matrimonial/MatrimonialSearchDetails.aspx?MMID=" + MID
            window.open(url, 'win', 'height=600,width=700,resizable=no,scrollbars=yes,status=yes,top=10,left=10');
        }
        function OrderDetails(OrderId, Discount) {
            var url = "../Report/OrderDetail.aspx?OID=" + OrderId + "&Discount=" + Discount
            var Details = window.open(url, '', 'toolbar=0,scrollbars=1,location=0,menubar=0,resizable=0,status=1,width=650,height=600,top=10,left=10');
        }
        function DDOrderDetails(OrderId) {
            var url = "../Report/DiamondOrderDetail.aspx?OID=" + OrderId
            var Details = window.open(url, '', 'toolbar=0,scrollbars=1,location=0,menubar=0,resizable=0,status=1,width=850,height=600,top=10,left=10');
        }
        function ProductReview(PRID) {
            var url;
            url = "ReviewDetails.aspx?PRID=" + PRID
            window.open(url, 'win', 'height=400,width=700,resizable=no,scrollbars=yes,status=yes,top=10,left=10');
        }
        function CheckMailSelection(spanChk) {
            var doc = document.forms[0];
            var theBox = spanChk;
            var elm = theBox.form.elements;
            strIf = "NO";
            if (doc.DDLEmailTemplate.selectedIndex == 0) {
                alert("Please Select Template Name...");
                document.getElementById("DDLEmailTemplate").focus();
                return false;
            }
            if (doc.DDlSMTPAddress.selectedIndex == 0) {
                alert("Please Select SMTPEmailAddress...");
                document.getElementById("DDlSMTPAddress").focus();
                return false;
            }

            for (i = 0; i < elm.length; i++) {
                if (elm[i].type == "checkbox" && elm[i].id != "chkAll") {
                    if (elm[i].checked == true) {
                        strIf = "YES";
                    }
                }
            }

            if (Trim(strIf) == "NO") {
                alert("Select Atleast One Email Address To Send Mail ! ");
                return false;
            }
            else {
                if (confirm("Are You Sure Want To Send Mail ? ")) {
                    return (true);
                }
                else {
                    return (false);
                }
            }
        }
    </script>

</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0">
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager runat="Server" EnablePartialRendering="true" ID="ScriptManager1" />
    <table id="tblMain" cellspacing="0" cellpadding="0" width="100%" align="center">
        <tr>
            <td valign="top" align="center">
                <table class="tablebg" id="tblSearch" cellspacing="1" cellpadding="1" width="99%"
                    align="center" border="0">
                    <tr class="tablebg">
                        <td class="tablebg" colspan="2">
                            <b>Search
                                <%=Session["SearchName"]%></b>
                        </td>
                    </tr>
                    <asp:Panel ID="pnlDate" runat="server" Visible="false">
                        <tr class="tableInnerTr">
                            <td width="20%" align="right">
                                From Date&nbsp;
                            </td>
                            <td width="30%" valign="top">
                                <asp:TextBox ID="txtFromDate" runat="server" MaxLength="25" Width="100px" ReadOnly="true"></asp:TextBox>
                                <img id="imgCal1" style="cursor: pointer;" runat="server" alt="Click to Show Calendar"
                                    align="middle" src="../Images/cal.gif" />
                                <asp:CalendarExtender ID="cal1" runat="server" PopupButtonID="imgCal1" TargetControlID="txtFromDate"
                                    Format="dd-MMM-yyyy" CssClass="zcCalendar">
                                </asp:CalendarExtender>
                            </td>
                            <td width="10%" align="right">
                                To Date&nbsp;
                            </td>
                            <td width="40%" valign="top">
                                <asp:TextBox ID="txtToDate" runat="server" MaxLength="25" Width="100px" ReadOnly="true"></asp:TextBox>
                                <img id="imgCal2" style="cursor: pointer;" runat="server" alt="Click to Show Calendar"
                                    align="middle" src="../Images/cal.gif" />
                                <asp:CalendarExtender ID="cal2" runat="server" PopupButtonID="imgCal2" TargetControlID="txtToDate"
                                    Format="dd-MMM-yyyy" CssClass="zcCalendar">
                                </asp:CalendarExtender>
                            </td>
                        </tr>
                    </asp:Panel>
                    <tr class="tableInnerTr">
                        <td width="20%" align="right">
                            Filter&nbsp;
                        </td>
                        <td colspan="3">
                            <asp:DropDownList ID="cmbSearch" runat="server" onChange="BlankBox();">
                                <asp:ListItem Value="0">Search Option</asp:ListItem>
                            </asp:DropDownList>
                            &nbsp;&nbsp;
                            <asp:TextBox ID="txtSearch" runat="server" MaxLength="50" Width="204px"></asp:TextBox>
                        </td>
                    </tr>
                    <asp:Panel ID="pnlStstus" runat="server" Visible="false">
                        <tr class="tableInnerTr">
                            <td width="20%" align="right">
                                Status&nbsp;
                            </td>
                            <td colspan="3">
                                <asp:DropDownList ID="cmbStatus" runat="server">
                                    <asp:ListItem Value="2">Both</asp:ListItem>
                                    <asp:ListItem Value="0">Active</asp:ListItem>
                                    <asp:ListItem Value="1">Not Active</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                        </tr>
                    </asp:Panel>
                    <asp:Panel ID="pnlOrderStatus" runat="server" Visible="false">
                        <tr class="tableInnerTr">
                            <td width="20%" align="right">
                                Order Type&nbsp;
                            </td>
                            <td colspan="3">
                                <asp:DropDownList ID="ddlStatus" runat="server">
                                    <asp:ListItem Value="">Select Order Type</asp:ListItem>
                                    <asp:ListItem Value="P">Pending</asp:ListItem>
                                    <asp:ListItem Value="CO">Confirm</asp:ListItem>
                                    <asp:ListItem Value="R">Reject</asp:ListItem>
                                    <asp:ListItem Value="C">Cancel</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                        </tr>
                    </asp:Panel>
                     <tr class="tableInnerTr">
                        <td width="20%" align="right">
                           Duration (Months)
                        </td>
                        <td width="15%">
                            <asp:DropDownList ID="ddlDuration" runat="server">
                            <asp:ListItem Value='3'>3</asp:ListItem>
                            <asp:ListItem Value='6'>6</asp:ListItem>
                            <asp:ListItem Value='12'>12</asp:ListItem>
                            <asp:ListItem Value='15'>15</asp:ListItem>
                            <asp:ListItem Value='18'>18</asp:ListItem>
                            <asp:ListItem Value='21'>21</asp:ListItem>
                            <asp:ListItem Value='24'>24</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td width="13%">
                        </td>
                        <td>
                            &nbsp;
                        </td>
                    </tr>
                    <tr class="tableInnerTr" id="trMemberType" runat="server" visible="false">
                        <td width="20%" align="right">
                            Member Type
                        </td>
                        <td width="15%">
                            <asp:DropDownList ID="cmbMemberType" runat="server">
                            </asp:DropDownList>
                        </td>
                        <td width="13%">
                        </td>
                        <td>
                            &nbsp;
                        </td>
                    </tr>
                    <asp:Panel ID="PnlNewsLetter" runat="server" Visible="false">
                        <tr class="tableInnerTr">
                            <td valign="middle" width="20%">
                                &nbsp;Email Template
                            </td>
                            <td  width="15%">
                                <asp:DropDownList ID="DDLEmailTemplate" runat="server" OnSelectedIndexChanged="DDLEmailTemplate_SelectedIndexChanged"
                                    AutoPostBack="true">
                                </asp:DropDownList>
                                <asp:HiddenField ID="hdnemailcontent" Value="0" runat="server" />
                            </td>
                            <td valign="middle" align="right"  width="13%">
                                Smtp Email Address
                            </td>
                            <td>
                                <asp:DropDownList ID="DDlSMTPAddress" runat="server">
                                </asp:DropDownList>
                            </td>
                        </tr>
                    </asp:Panel>
                    <tr class="tableInnerTr">
                        <td width="20%" align="right">
                            No. Of Record Per Page&nbsp;
                        </td>
                        <td colspan="3">
                            <asp:TextBox ID="txtRecord" runat="server" CssClass="numinput" Width="40px" MaxLength="3">15</asp:TextBox>
                        </td>
                    </tr>
                    <tr class="tableInnerTr">
                        <td align="center" colspan="4">
                            <asp:Button ID="BtnSearch" runat="server" CssClass="submit" Height="25px" Width="80px"
                                Text="Search" BorderWidth="0px" OnClick="BtnSearch_Click"></asp:Button>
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
                            <table class="tablebg" id="Table1" cellspacing="1" cellpadding="1" width="99%" border="0">
                                <tr>
                                    <td class="GRIDTITLE" align="center" style="height: 15px">
                                        <font size="2"><b>Manage Existing
                                            <%=Session["SearchName"]%></b>&nbsp;<strong>[Records Found :
                                                <asp:Label ID="lblRecCount" runat="server" CssClass="MSGRecCount"></asp:Label>
                                                ]</strong> </font>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="tableInnerTr" align="center">
                                        <asp:GridView ID="GVSearch" Width="100%" runat="server" CellPadding="0" CellSpacing="0"
                                            AllowSorting="True" AutoGenerateColumns="False" AlternatingRowStyle-CssClass="DGR_ALTERNATE"
                                            RowStyle-CssClass="DGR_ITEM" HeaderStyle-CssClass="DGR_HEADER" AllowPaging="True"
                                            HeaderStyle-Height="25px" OnPageIndexChanging="ChangePage" OnSorting="SortRecords"
                                            OnRowDataBound="ItemDataBound" BorderColor="#E0E4EA">
                                            <Columns>
                                                <asp:TemplateField HeaderStyle-CssClass="DGR_HEADER">
                                                    <HeaderTemplate>
                                                        <asp:CheckBox ID="chkAll" onclick="javascript:SelectAllCheckboxes(this);" runat="server"
                                                            AutoPostBack="false" ToolTip="Select/Deselect All"></asp:CheckBox>
                                                    </HeaderTemplate>
                                                    <ItemTemplate>
                                                        <asp:CheckBox ID="chkRecordId" runat="server"></asp:CheckBox>
                                                    </ItemTemplate>
                                                    <ItemStyle HorizontalAlign="Center" Width="10px" />
                                                    <HeaderStyle HorizontalAlign="Center" Width="10px" />
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderStyle-CssClass="DGR_HEADER" HeaderImageUrl="../Images/edit_record-Head.gif"
                                                    ItemStyle-Width="20">
                                                    <ItemTemplate>
                                                        <a href="<%=Session["PageAdd"]%>&MODE=EDIT&RecordId=<%#Eval(Session["RecordKey"].ToString())%>">
                                                            <img class="ShowHand" alt="Click For Edit Record" src="../Images/edit_record.gif"
                                                                border="0"></a>
                                                    </ItemTemplate>
                                                    <ItemStyle HorizontalAlign="Center" Width="10px" />
                                                    <HeaderStyle HorizontalAlign="Center" Width="10px" />
                                                </asp:TemplateField>
                                            </Columns>
                                            <RowStyle CssClass="DGR_ITEM" />
                                            <HeaderStyle CssClass="DGR_HEADER" />
                                            <AlternatingRowStyle CssClass="DGR_ALTERNATE" />
                                            <PagerStyle CssClass="DGR_PAGER"></PagerStyle>
                                            <PagerSettings Position="TopAndBottom" />
                                        </asp:GridView>
                                    </td>
                                </tr>
                            </table>
                            <table class="tablebg" id="tbldelete" cellspacing="1" cellpadding="1" width="99%"
                                border="0">
                                <tr>
                                    <td class="tableInnerTr" align="center">
                                        <asp:Button ID="btnUpdate" runat="server" BorderWidth="0px" CssClass="submit" Height="26px"
                                            OnClick="btnUpdate_Click" Text="Update" Width="80px" Visible="false" />
                                        <asp:Button ID="btnMember" runat="server" BorderWidth="0px" CssClass="submit" Height="26px"
                                            OnClick="btnMember_Click" Text="Activate" Width="80px" Visible="false" />
                                        <asp:Button ID="btnDelete" runat="server" BorderWidth="0px" CssClass="submit" Height="26px"
                                            OnClick="btnDelete_Click" Text="Delete" Width="80px" />
                                        <asp:Button ID="btnExport" runat="server" BorderWidth="0px" CssClass="submit" Height="26px"
                                            Text="Export" Width="80px" OnClick="btnExport_Click" />
                                        <asp:Button ID="btnSendNewsLetter" BorderWidth="0px" CssClass="submit" Height="26px"
                                            runat="server" Text="Send" Visible="false" OnClick="btnSendNewsLetter_Click" />
                                    </td>
                                </tr>
                                <tr class="tableInnerTr">
                                    <asp:Panel ID="OrderStatusPanel" runat="server" Visible="false">
                                        <td align="right" width="50%">
                                            Order Status
                                            <asp:DropDownList ID="ddlorderStatus" runat="server">
                                            </asp:DropDownList>
                                        </td>
                                        <td align="left" width="50%" class="tableInnerTr">
                                            <asp:Button ID="btnUpdateOrder" runat="server" BorderWidth="0px" CssClass="submit"
                                                Height="26px" Visible="false" Text="Update Order" Width="125px" OnClick="btnUpdateOrder_Click" />
                                        </td>
                                    </asp:Panel>
                                </tr>
                            </table>
                        </asp:Panel>
                    </ContentTemplate>
                    <Triggers>
                        <asp:AsyncPostBackTrigger ControlID="BtnSearch" EventName="Click" />
                        <asp:PostBackTrigger ControlID="btnExport" />
                    </Triggers>
                </asp:UpdatePanel>
            </td>
        </tr>
    </table>
    </form>
</body>
</html>
