<%@ page language="C#" autoeventwireup="true" inherits="Master_CategoryManage, App_Web_categorymanage.aspx.34b57aca" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript">
        function validate()
        {
            var doc = document.forms[0];
            if (Trim(doc.txtCategoryName.value) == "")
            {
                alert("Please Enter Category Name...");
                document.forms[0].txtCategoryName.focus()
                return false;
            }
            else
            {
                return true;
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
        function chkCode()
        {
            var doc = document.forms[0];
            if (Trim(doc.txtcode.value) == "0" || Trim(doc.txtcode.value) == "00" || Trim(doc.txtcode.value) == "000")
            {
                doc.txtcode.value = "";
            }
            if (Trim(doc.txtcode.value) != "" && parseInt(doc.txtcode.value.length) == 1)
            {
                doc.txtcode.value = "00" + Trim(doc.txtcode.value.toUpperCase());
            }
            if (Trim(doc.txtcode.value) != "" && parseInt(doc.txtcode.value.length) == 2)
            {
                doc.txtcode.value = "0" + Trim(doc.txtcode.value.toUpperCase());
            }
            if (Trim(doc.txtcode.value) != "" && parseInt(doc.txtcode.value.length) == 3)
            {
                doc.txtcode.value = Trim(doc.txtcode.value.toUpperCase());
            }
        }
    </script>

</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('txtCategoryName').focus();">
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" />
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <table id="tblMain" cellspacing="0" cellpadding="0" width="99%" align="center">
                <tr>
                    <td valign="top" align="center">
                        <table width="100%" class="tablebg" cellspacing="1" cellpadding="1">
                            <tr>
                                <th colspan="2" align="left">
                                    <font size="2"><b>Manage Category </b></font><font size="1">(Field Marks with * are
                                        required)</font>
                                </th>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Category Name*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtCategoryName" runat="server" Width="255px" MaxLength="255"></asp:TextBox>
                                    <asp:HiddenField ID="hdnCtype" runat="server" />
                                </td>
                            </tr>
                            <asp:Panel ID="pnlCode" runat="server" Visible="true">
                                <tr>
                                    <td class="tableInnerTr" width="20%" align="right">
                                        Category Code&nbsp;
                                    </td>
                                    <td class="tableInnerTr" width="80%">
                                        <asp:TextBox ID="txtcode" runat="server" Width="50px" MaxLength="3"></asp:TextBox>
                                    </td>
                                </tr>
                            </asp:Panel>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Status&nbsp;
                                </td>
                                <td align="left" valign="top" class="tableInnerTr">
                                    <asp:CheckBox ID="chkStatus" runat="server" Text=" Active" Checked="true" CssClass="chkTxt"
                                        AutoPostBack="true" OnCheckedChanged="chkStatus_CheckedChanged" />
                                </td>
                            </tr>
                            <tr id="trclass1" runat="server" visible="false">
                                <td class="tableInnerTr" width="20%" align="right">
                                    Classification 1
                                </td>
                                <td align="left" valign="top" class="tableInnerTr">
                                    <asp:TextBox ID="txtClassification1" runat="server" Width="255px" MaxLength="99"></asp:TextBox>
                                </td>
                            </tr>
                            <tr id="trclass2" runat="server" visible="false">
                                <td class="tableInnerTr" width="20%" align="right">
                                    Classification 2
                                </td>
                                <td align="left" valign="top" class="tableInnerTr">
                                    <asp:TextBox ID="txtClassification2" runat="server" Width="255px" MaxLength="99"></asp:TextBox>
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
                    </td>
                </tr>
            </table>

        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="BtnSubmit" />
        </Triggers>
    </asp:UpdatePanel>
    </form>
</body>
</html>
