<%@ page language="C#" autoeventwireup="true" inherits="App_Admin_AppTop, App_Web_apptop.aspx.99b31b33" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>
    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script type="text/javascript" language="javascript">
        function TimeOutRedirect()
        {
        try
        {
            if (self.parent.frames.length != 0)
            self.parent.location="../Logout.aspx";
        }
        catch (Exception) {}

        }
        
    </script>

    <script type="text/javascript">
	        var td2;
	        function hl  (td) { if (td!=undefined && td!=td2) { document.getElementById(td).className="text"; } }
	        function hl2 (td) 
	        { 
	        if (td!=undefined && td!=td2) { document.getElementById(td).className="text"; } }
	        function uhl (td) { if (td!=undefined && td!=td2) { document.getElementById(td).className="text"; } }
	        
	        function opn (td) 
	        {
	            var td3=td2; td2=""; uhl(td3); hl2(td); td2=td; 
	        }
             function ShowMe(mMe)
             {
                mMe.leftmargin = "0";
             }
            
             function HideMe(mMe)
             {
                mMe.leftmargin = "-20";
             }
    </script>

    <%--Current Date From Java Script
    <script type="text/javascript">
          var currentDate = new Date()
          var day = currentDate.getDate()
          var month = currentDate.getMonth()
          var year = currentDate.getFullYear()
          document.write("<b>" + day + "/" + month + "/" + year + "</b>")
    </script>--%>
</head>
<body>
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" />
    <asp:UpdatePanel ID="UpdatePanel1" UpdateMode="Conditional" runat="server">
        <Triggers>
            <asp:AsyncPostBackTrigger ControlID="Timer1" EventName="Tick" />
        </Triggers>
        <ContentTemplate>
            <table width="100%" cellpadding="0" cellspacing="0">
                <tr>
                    <td width="60%">
                        <table width="98%" align="center">
                            <tr>
                                <td align="left" class="heading2">
                                    <asp:Literal ID="litCompanyName" runat="server"></asp:Literal>
                                </td>
                                <td align="right" class="heading2">
                                     <asp:Literal ID="LitLanguage" runat="server"></asp:Literal>
                                </td>
                            </tr>
                        </table>
                    </td>
                    <td width="40%" height="61" background="../Images/top1.jpg">
                        <table width="98%" align="center">
                            <tr>
                                <td class="heading2">
                                    <span class="heading1">DreamSoft</span> Admin Panel
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <table width="98%" border="0" cellpadding="1" cellspacing="1">
                                        <tr>
                                            <td class="text" valign="top">
                                                <img src="../Images/user.jpg" border="0" />
                                            </td>
                                            <td class="text" valign="middle">
                                                &nbsp; Name:<strong>
                                                    <asp:Label ID="lblUserName" runat="server"></asp:Label></strong>
                                            </td>
                                            <td class="text" valign="top">
                                                <img src="../Images/ChangePassword.gif" border="0" />
                                            </td>
                                            <td class="text" valign="middle">
                                                &nbsp; <a id="tab10" href='../Administrator/ChangePassword.aspx' target='Details'
                                                    onclick="opn(this.id);parent.frames[3].location.href='ToolbarEmpty.aspx';parent.frames[4].location.href='ToolbarEmpty.aspx';parent.frames[5].location.href='../Administrator/ChangePassword.aspx';">
                                                    Change Password</a>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td colspan="2" height="6">
                    </td>
                </tr>
            </table>
        </ContentTemplate>
    </asp:UpdatePanel>
    <asp:Timer ID="Timer1" OnTick="Timer1_Tick" runat="server" Interval="10000">
    </asp:Timer>
    <asp:HiddenField ID="HdnUserId" runat="server" />
    <asp:HiddenField ID="HdnUserName" runat="server" />
    <asp:HiddenField ID="HdnGroupId" runat="server" />
    <asp:HiddenField ID="HdnLanguageId" runat="server" />
    </form>
</body>
</html>
