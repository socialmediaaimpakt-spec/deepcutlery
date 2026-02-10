<%@ page language="C#" autoeventwireup="true" inherits="Master_ProductSizeClassification, App_Web_productsizeclassification.aspx.34b57aca" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit.HTMLEditor"
    TagPrefix="HTMLEditor" %>
<%--<%@ Register TagPrefix="FTB" Namespace="FreeTextBoxControls" Assembly="FreeTextBox" %>--%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript">
        function validate() {
            var doc = document.forms[0];
            if (Trim(doc.txtClassification.value) == "") {
                alert("Please Enter " + doc.HdnHeading.value + " ...");
                document.forms[0].txtClassification.focus();
                return false;
            }
            if (Trim(doc.txtSizeClassification.value) == "") {
                alert("Please Enter " + doc.HdnHeading1.value + " ...");
                document.forms[0].txtSizeClassification.focus();
                return false;
            }
            if (doc.cmbUnit.selectedIndex == 0) {
                alert("Please Select Unit...");
                document.forms[0].cmbUnit.focus();
                return false;
            }
            if (doc.cmbCurrency.selectedIndex == 0) {
                alert("Please Select Currency...");
                document.forms[0].cmbCurrency.focus();
                return false;
            }
            else {
                return true;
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

</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('txtClassification').focus();">
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
    </asp:ToolkitScriptManager>
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Always">
        <ContentTemplate>
            <table id="tblMain" cellspacing="0" cellpadding="0" width="99%" align="center">
                <tr>
                    <td valign="top" align="center">
                        <table class="tablebg" id="tblProduct" cellspacing="1" cellpadding="1" width="99%"
                            align="center" border="0">
                            <tr>
                                <td class="tablebg" colspan="2">
                                    <b>Product Details</b>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    <b>Category</b>&nbsp;
                                </td>
                                <td valign="top" align="left">
                                    &nbsp;<asp:Label ID="lblCategory" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    <b>Sub Category</b>&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:Label ID="lblSubCategory" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    <b>Brand Name</b>&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:Label ID="lblBrand" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    <b>Product Name</b>&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:Label ID="lblProduct" runat="server"></asp:Label>
                                    &nbsp;&nbsp;<asp:Label ID="lblCode" runat="server"></asp:Label>
                                    &nbsp;<asp:Label ID="lblUnit" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    <b>Price</b>&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:Label ID="lblPrice" runat="server"></asp:Label>
                                    &nbsp;<asp:Label ID="lblCurrency" runat="server"></asp:Label>
                                </td>
                            </tr>
                        </table>
                        <asp:Panel ID="pnlClassification1" runat="server" Visible="false">
                            <table class="tablebg" id="tblClassification1" cellspacing="1" cellpadding="1" width="99%"
                                align="center" border="0">
                                <tr>
                                    <td class="tablebg" colspan="2">
                                        <b>
                                            <asp:Label ID="lblClassification3" runat="server"></asp:Label>
                                            Details</b>
                                    </td>
                                </tr>
                                <tr class="tableInnerTr">
                                    <td width="20%" valign="middle" align="right">
                                        <b>
                                            <asp:Label ID="lblHeading1" runat="server"></asp:Label></b>&nbsp;
                                    </td>
                                    <td width="80%" valign="top">
                                        <asp:Label ID="lblClassification1Name" runat="server"></asp:Label>&nbsp;
                                        <asp:Label ID="lblClassification1Unit" runat="server"></asp:Label>
                                    </td>
                                </tr>
                                <tr class="tableInnerTr">
                                    <td valign="middle" align="right">
                                        <b>Price</b>&nbsp;
                                    </td>
                                    <td valign="top">
                                        <asp:Label ID="lblClassification1Price" runat="server"></asp:Label>&nbsp;
                                        <asp:Label ID="lblClassification1Currency" runat="server"></asp:Label>
                                    </td>
                                </tr>
                            </table>
                        </asp:Panel>
                        <table class="tablebg" id="tblClassification2" cellspacing="1" cellpadding="1" width="99%"
                            align="center" border="0">
                            <tr>
                                <td class="tablebg" colspan="2">
                                    <b>
                                        <asp:Label ID="lblClassification1" runat="server"></asp:Label>/<asp:Label ID="lblClassification2" runat="server"></asp:Label>
                                        Details</b>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" valign="top" align="right">
                                    <asp:Label ID="lblHeading" runat="server"></asp:Label>*&nbsp;
                                </td>
                                <td valign="top" width="620px" colspan="2">
                                    &nbsp;<asp:TextBox ID="txtClassification" runat="server" MaxLength="500" Width="500px" TextMode="MultiLine"></asp:TextBox><br />eg.(Navy/Gold,Navy/Red,Navy/Grey)
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" valign="top" align="right">
                                    <asp:Label ID="lblHeading2" runat="server"></asp:Label>*&nbsp;
                                </td>
                                <td valign="top" width="80%">
                                    <table class="tablebg" id="Table3" runat="server" width="100%" border="0" valign="top"
                                        cellpadding="0" cellspacing="0">
                                        <tr valign="top" class="tableInnerTr">
                                            <td valign="top" width="620px" colspan="2">
                                                &nbsp;<asp:TextBox ID="txtSizeClassification" runat="server" MaxLength="500" Width="500px" TextMode="MultiLine"></asp:TextBox><br />eg.(S,M,L,XL,2XL)
                                            </td>
                                            <%--<td align="right" valign="top" class="tableInnerTr">
                                                &nbsp;<asp:CheckBox ID="chkStatus" runat="server" Text=" Active" Checked="true" CssClass="chkTxt"
                                                    OnCheckedChanged="chkStatus_CheckedChanged" AutoPostBack="true" />&nbsp;&nbsp;&nbsp;
                                            </td>--%>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    Price&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:TextBox ID="txtPrice" runat="server" MaxLength="10" Width="100px" CssClass="numinput"></asp:TextBox>&nbsp;
                                    &nbsp; &nbsp;<asp:DropDownList ID="cmbUnit" runat="server">
                                    </asp:DropDownList>
                                    &nbsp;&nbsp;
                                    <asp:DropDownList ID="cmbCurrency" runat="server">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr class="tableInnerTr" visible="false" style="display: none">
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
                                        <HTMLEditor:Editor runat="server" ID="txtDetails" Height="300px" AutoFocus="true"
                                            Width="100%" />
                                        <%--<FTB:FreeTextBox ID="txtDetails" runat="Server" Text="" Width="100%" Height="150px"
                                            EnableHtmlMode="False" />--%>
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
                                    <asp:HiddenField ID="HdnProductClassificationId" runat="server" Value="0" />
                                    <asp:HiddenField ID="HdnClassificationLevel" runat="server" Value="0" />
                                    <asp:HiddenField ID="HdnClassificationLevelId" runat="server" Value="0" />
                                    <asp:Button ID="BtnSubmit" runat="server" CssClass="submit" Height="25px" Width="180px"
                                        Text="Save Classification" BorderWidth="0px" OnClick="BtnSubmit_Click"></asp:Button>&nbsp;
                                    <asp:Button ID="BtnReset" runat="server" CssClass="submit" Height="25px" Width="80px"
                                        Text="Reset" BorderWidth="0px" OnClick="BtnReset_Click"></asp:Button>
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
                       
                    </td>
                </tr>
            </table>
        </ContentTemplate>
    </asp:UpdatePanel>
    <asp:HiddenField ID="HdnHeading" runat="server" Value="" />
    <asp:HiddenField ID="HdnHeading1" runat="server" Value="" />
    </form>
</body>
</html>
