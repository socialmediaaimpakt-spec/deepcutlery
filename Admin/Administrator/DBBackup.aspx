<%@ page language="C#" autoeventwireup="true" inherits="Admin_Administrator_BackUpDataBase, App_Web_dbbackup.aspx.ebdf8685" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>DBBackUp</title>
    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">
</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0">
    <form id="Form1" method="post" runat="server">

    <table width="98%" border="0" cellspacing="1" cellpadding="1" align="center">
        <tr>
            <td>
                <table class="tablebg" id="Table1" cellspacing="1" cellpadding="3" width="99%" border="0"
                    align="center">
                    <tr>
                        <td class="tablebg" colspan="2">
                            <b>SQL SERVER DATABASE BACKUP</b>
                        </td>
                    </tr>
                    <tr class="tableInnerTr">
                        <td valign="middle" align="center" colspan="2">
                            <img src="../Images/DB-BackUp.jpg" width="420" height="315" align="absMiddle" border="0">
                        </td>
                    </tr>
                    <tr class="tableInnerTr">
                        <td align="center" colspan="2">
                            <asp:Button ID="BtnSubmit" runat="server" Height="24px" Text="Take BackUp" BorderWidth="0px"
                                Width="104px" CssClass="submit" OnClick="BtnSubmit_Click"></asp:Button>&nbsp;
                        </td>
                    </tr>
                    
                </table>
            </td>
        </tr>
    </table>
    </form>
</body>
</html>
