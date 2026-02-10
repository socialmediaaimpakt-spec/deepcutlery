<%@ page language="C#" autoeventwireup="true" inherits="ForumResponseManage, App_Web_forumresponsemanage.aspx.ae4f2567" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit.HTMLEditor"
    TagPrefix="HTMLEditor" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml" lang="en" xml:lang="en">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">
    <link href="../Include/zcCalendar.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript">
        function validate() {
            var doc = document.forms[0];
            var fileExt = Right(Trim(doc.ImgTL.value), 3);

            if (document.getElementById("cmbForumTitle").value == 0) {
                alert("Please Select Forum Title.");
                document.getElementById("cmbForumTitle").focus();
                return false;
            }
            if (doc.ImgTL.value != "") {

                if (fileExt.toLowerCase() == "jpg") {
                    return true;
                }
                else if (fileExt.toLowerCase() == "gif") {
                    return true;
                }
                else if (fileExt.toLowerCase() == "png") {
                    return true;
                }
                else {
                    alert(" File Extension Should Be Either JPG,GIF or PNG ");
                    return false;
                }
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

    <script language="vbscript">
		function check()			
			bulletin=split(frmbulletin.boardfile.value,"\")
			document.frmbulletin.hidpath.value =bulletin(ubound(bulletin))
		End function
		function suppresskey()
			window.event.returnValue=false
		End function
    </script>

</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('cmbForumTitle').focus();">
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager runat="Server" EnablePartialRendering="true" ID="ScriptManager1" />
    <%--<asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Always">
        <ContentTemplate>--%>
    <table class="tablebg" id="Table15" cellspacing="1" cellpadding="1" width="99%" align="center"
        border="0">
        <tr>
            <td class="tablebg" colspan="2">
                <b><%=Session["SearchName"]%> Details</b>
            </td>
        </tr>
        <asp:UpdateProgress runat="server" ID="UpdatePanelProgress" DynamicLayout="true">
            <ProgressTemplate>
                <img id="ImgWait" runat="Server" src="../Images/wait.gif" alt="" />
                Please Wait...
            </ProgressTemplate>
        </asp:UpdateProgress>
        <tr class="tableInnerTr">
            <td width="20%" align="right">
                <%=Session["SearchName"]%> Title&nbsp;
            </td>
            <td valign="top">
                <asp:DropDownList ID="cmbForumTitle" runat="server">
                    <asp:ListItem Value="0">Select  Title</asp:ListItem>
                </asp:DropDownList>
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
            </td>
        </tr>
        <tr class="tableInnerTr">
            <td width="20%" align="right">
                Select File&nbsp;
            </td>
            <td valign="top">
                <%--<asp:FileUpload ID="ImgTL" BackColor="#dddddd" BorderColor="#dddddd" Enabled="true"
                    EnableTheming="false" EnableViewState="false" Font-Bold="false" Font-Italic="false"
                    ForeColor="#dddddd" runat="server" SkinID="string" ToolTip="Select Image" Visible="true"
                    Height="20px" onkeypress="suppresskey()" style="border-top-style: groove;
                    border-right-style: groove; border-left-style: groove; height: 20px; border-bottom-style: groove" />--%>
                <input onkeypress="suppresskey()" id="ImgTL" type="file" size="45" height="20px"
                    name="fileUpload" runat="server" />
                &nbsp;<a id="aView" runat="server" target="_blank"><asp:Label ID="lblViewImg" runat="server"
                    Text="View"></asp:Label></a>&nbsp; [Image Size Should Be 500 X 500]
                    <asp:HiddenField ID="HdnImageName" runat="server" />
            </td>
        </tr>
        <tr class="tableInnerTr">
            <td colspan="2">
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
                    <HTMLEditor:Editor runat="server" ID="txtResponseDetails" Height="300px" AutoFocus="true"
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
    <%-- </ContentTemplate>
    </asp:UpdatePanel>--%>
    </form>
</body>
</html>
