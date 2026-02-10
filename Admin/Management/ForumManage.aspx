<%@ page language="C#" autoeventwireup="true" inherits="ForumManage, App_Web_forummanage.aspx.ae4f2567" enableEventValidation="false" viewStateEncryptionMode="Never" %>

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

    <script type="text/javascript" language="javascript">
        function validate() {
            var doc = document.forms[0];
            if (Trim(doc.txtForumName.value) == "") {
                alert("Please Enter Forum Title.");
                document.forms[0].txtForumName.focus();
                return false;
            }
            else {
                return true;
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

    <style type="text/css">
        .style1
        {
            height: 26px;
        }
    </style>
</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0">
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
    </asp:ToolkitScriptManager>
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <table id="Table2" cellspacing="0" cellpadding="0" width="100%" align="center">
                <tr>
                    <td align="center">
                        <table id="tblMain" cellspacing="1" cellpadding="1" width="99%" align="center" class="tablebg">
                            <tr>
                                <td class="tablebg" colspan="2">
                                    <b> <%=Session["SearchName"]%> Details</b>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                     <%=Session["SearchName"]%> Title*&nbsp;
                                </td>
                                <td valign="top">
                                    <asp:TextBox ID="txtForumName" runat="server" MaxLength="100" Width="300px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Status&nbsp;
                                </td>
                                <td align="left" valign="top" class="tableInnerTr">
                                    <asp:CheckBox ID="chkStatus" runat="server" Text=" Active" Checked="true" CssClass="chkTxt"
                                        AutoPostBack="true" OnCheckedChanged="chkStatus_CheckedChanged" />
                                </td>
                            </tr>
                            <asp:UpdateProgress runat="server" ID="UpdateProgress1" DynamicLayout="true">
                                <ProgressTemplate>
                                    <img id="Img1" runat="Server" src="../Images/wait.gif" alt="" />
                                    Please wait...
                                </ProgressTemplate>
                            </asp:UpdateProgress>
                        </table>
                    </td>
                </tr>
            </table>
        </ContentTemplate>
    </asp:UpdatePanel>
    <table id="Table1" cellspacing="1" cellpadding="1" width="99%" align="center" class="tablebg">
        <%-- <tr class="tableInnerTr">
            <td width="20%" align="right" class="style1">
                Select File*&nbsp;
            </td>
            <td valign="top" class="style1">
                <input onkeypress="suppresskey()" id="ImgTL" type="file" size="45" height="20px"
                    name="fileUpload" runat="server" />
            </td>
        </tr>--%>
        <tr class="tableInnerTr">
            <td align="center" colspan="2">
                <asp:Button ID="BtnSubmit" CssClass="submit" runat="server" Height="25px" Width="80px"
                    Text="Save" OnClick="BtnSubmit_Click"></asp:Button>
            </td>
        </tr>
    </table>
    </form>
</body>
</html>
