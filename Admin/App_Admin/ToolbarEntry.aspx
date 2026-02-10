<%@ page language="C#" autoeventwireup="true" inherits="App_Admin_ToolbarEntry, App_Web_toolbarentry.aspx.99b31b33" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Untitled Page</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">
</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0">
    <form id="form1" runat="server">
    <table id="tblMenuMain" cellspacing="0" cellpadding="0" width="99.5%" align="center"
        border="0">
        <tr>
            <td>
                <table id="AddEditMenu" width="100%">
                    <tr>
                        <asp:Panel ID="pnlEdit" runat="server">
                            <td class="itm" onmouseover="this.className='itm1';" onmouseout="this.className='itm';"
                                width="10%">
                                <a href="<%=Session["PageEdit"]%>" target="Details">
                                    <img src="../Images/Edit.gif" border="0"><br>
                                    <b>Edit / Delete</b></a>
                            </td>
                        </asp:Panel>
                        <asp:Panel ID="pnlAdd" runat="server">
                            <td class="itm" onmouseover="this.className='itm1';" onmouseout="this.className='itm';"
                                width="10%">
                               
                                <a href="<%=Session["PageAdd"]%>" target="Details">
                                    <img src="../Images/AddNew.gif" border="0"><br>
                                    <b>Add New</b></a>
                            </td>
                        </asp:Panel>
                        <td align="center" valign="top">
                             
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
    </form>
</body>
</html>
