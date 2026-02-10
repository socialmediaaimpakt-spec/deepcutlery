<%@ page language="C#" autoeventwireup="true" inherits="Admin_Administrator_BackUpDataBase, App_Web_backupdatabase.aspx.ebdf8685" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<head id="Head1" runat="server">
    <title>DBBackUp</title>
    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">
</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0">
    <form id="Form1" method="post" runat="server">
        <table width="99%" border="0" cellspacing="0" cellpadding="0" align="center" height="50">
            <tr>
                <td width="15%">
                </td>
                <td width="85%" style="background-image: url(../Images/ERPBannerLogo.jpg); background-position-x: right;
                    background-repeat: no-repeat;">
                    <div align="left" class="MsgBox">
                        <asp:Label ID="Label1" runat="server" CssClass="OperationMessage"></asp:Label>
                    </div>
                </td>
            </tr>
        </table>
        <table width="98%" border="0" cellspacing="1" cellpadding="1" align="center">
            <tr>
                <td>
                    <table class="tablebg" id="Table1" cellspacing="1" cellpadding="3" width="99%" border="0"
                        align="center">
                        <tr>
                            <td class="tablebg">
                                <b><b>SQL SERVER DATABASE BACKUP </b></b>
                            </td>
                        </tr>
                        <tr class="tableInnerTr">
                            <td valign="middle" align="center">
                                <strong>
                                    <asp:Label ID="lblMsg" runat="server" Font-Bold="True" Font-Names="Verdana"></asp:Label><br>
                                    <asp:Label ID="lblMsg1" runat="server" Font-Bold="True" Font-Names="Verdana" ForeColor="Blue"></asp:Label></strong></td>
                        </tr>
                        <tr class="tableInnerTr">
                            <td valign="middle" align="center">
                                <img src="../Images/DB-BackUp-Com.gif" align="absMiddle" border="0">
                            </td>
                        </tr>
                        <tr class="tableInnerTr">
                            <td valign="middle" align="center">
                                <asp:Button ID="btnDownDB" runat="server" Height="24px" Text="Download" BorderWidth="0px"
                                    Width="124px" CssClass="submit" OnClick="btnDownDB_Click"></asp:Button>
                                <asp:Button ID="BtnSubmit" runat="server" Height="24px" Text="Close" BorderWidth="0px"
                                    Width="104px" CssClass="submit"></asp:Button>&nbsp;</td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
