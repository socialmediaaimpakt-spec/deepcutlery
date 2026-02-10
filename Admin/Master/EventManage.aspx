<%@ page language="C#" autoeventwireup="true" inherits="Master_EventManage, App_Web_eventmanage.aspx.34b57aca" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%--<%@ Register TagPrefix="FTB" Namespace="FreeTextBoxControls" Assembly="FreeTextBox" %>--%>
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
            if (Trim(doc.txtEventName.value) == "")
            {
                alert("Please Enter " + doc.HdnEventName.value + " Name.");
                document.forms[0].txtEventName.focus();
                return false;
            }
            else
            {
                return true;
            }
        }
        function CheckNumeric(spanChk)
        {
            var doc = document.forms[0];
            var patt = /(\d*)\.{1}(\d{0,2})/;
            var donepatt = /^(\d*)\.{1}(\d{2})$/;
            var str = spanChk.value;
            var result;
            if (!str.match(donepatt))
            {
                result = str.match(patt);
                if (result != null)
                {
                    spanChk.value = spanChk.value.replace(/[^\d]/gi, '');
                    str = result[1];
                    spanChk.value = str;
                }
                else
                {
                    if (spanChk.value.match(/[^\d]/gi))
                        spanChk.value = spanChk.value.replace(/[^\d]/gi, '');
                }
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
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('txtEventName').focus();">
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager runat="Server" EnablePartialRendering="true" ID="ScriptManager1" />
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Always">
        <ContentTemplate>
            <table id="tblMain" cellspacing="1" cellpadding="1" width="99%" align="center" class="tablebg">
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
                    <td valign="top">
                        <asp:TextBox ID="txtEventName" runat="server" MaxLength="100" Width="292px"></asp:TextBox>
                    </td>
                </tr>
                <tr class="tableInnerTr">
                    <td width="20%" align="right">
                        Applicable Date&nbsp;
                    </td>
                    <td valign="top">
                        <asp:TextBox ID="txtApplicableDate" runat="server" MaxLength="25" Width="100px" ReadOnly="true"></asp:TextBox>
                        <img id="imgCal" style="cursor: pointer;" runat="server" alt="Click to Show Calendar"
                            align="middle" src="../Images/cal.gif" />
                        <asp:CalendarExtender ID="cal" runat="server" PopupButtonID="imgCal" TargetControlID="txtApplicableDate"
                            Format="dd-MMM-yyyy" CssClass="zcCalendar">
                        </asp:CalendarExtender>
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Duration&nbsp;&nbsp;<asp:TextBox ID="txtEventDuration"
                            runat="server" MaxLength="3" Width="50px" CssClass="numinput"></asp:TextBox>(Days)&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;(Note:-
                        0 days for infinity)
                    </td>
                </tr>
                <tr class="tableInnerTr">
                    <td width="20%" align="right">
                        Status&nbsp;
                    </td>
                    <td valign="top">
                        <asp:CheckBox ID="chkStatus" runat="server" Text=" Active" Checked="true" CssClass="chkTxt"
                            OnCheckedChanged="chkStatus_CheckedChanged" AutoPostBack="true" />
                    </td>
                </tr>
                <tr class="tableInnerTr">
                    <td colspan="2">
                    <asp:HiddenField ID="hdnEventDetails" runat="server" Value="" />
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
                            <HTMLEditor:Editor runat="server" ID="txtEventDetails" Height="300px" AutoFocus="true"
                                Width="100%" />
                        </asp:Panel>
                        <asp:CollapsiblePanelExtender ID="cpe" runat="Server" TargetControlID="Panel1" CollapsedSize="5"
                            ExpandedSize="0" ExpandControlID="Panel2" CollapseControlID="Panel2" AutoCollapse="false"
                            AutoExpand="false" TextLabelID="Label1" Collapsed="true" ImageControlID="Image1"
                            SuppressPostBack="true" ExpandedText="(Hide Product Details...)" CollapsedText="(Show Product Details...)"
                            ExpandedImage="../Images/collapse_blue.jpg" CollapsedImage="../Images/expand_blue.jpg">
                        </asp:CollapsiblePanelExtender>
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
        </ContentTemplate>
        <Triggers>
       
        </Triggers>
    </asp:UpdatePanel>
    
    <asp:HiddenField ID="HdnEventName" Value="" runat="server" />
    </form>
</body>
</html>
