<%@ page language="C#" autoeventwireup="true" inherits="Admin_Administrator_DBBackupWait, App_Web_dbbackupwait.aspx.ebdf8685" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>DB BackUp</title>
    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">
</head>
<body bottommargin="0" leftmargin="0" topmargin="0" onload="window.location.href='BackUpDataBase.aspx'"
    rightmargin="0">
    <form id="Form1" method="post" runat="server">
    <br />
    <table class="tablebg" id="Table1" cellspacing="1" cellpadding="3" width="99%" border="0"
        align="center">
        <tr>
            <td class="tablebg">
                <b>SQL SERVER DATABASE BACKUP</b>
            </td>
        </tr>
        <tr class="tableInnerTr">
            <td valign="middle" align="center">
                <img src="../Images/SaveDB.gif" align="absMiddle" border="0">
            </td>
        </tr>
        <tr class="tableInnerTr">
            <td valign="middle" align="center">
                <img src="..\Images\wait.gif" border="0" align="absMiddle">&nbsp; <b><font size="2">
                    Please Wait ...</font></b>
            </td>
        </tr>
    </table>
    </form>
</body>
</html>
