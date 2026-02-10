<%@ page language="C#" autoeventwireup="true" inherits="ProductMasterMultipleSpeciifations1, App_Web_productmastermultiplespeciifations1.aspx.34b57aca" enableviewstatemac="false" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit.HTMLEditor"
    TagPrefix="HTMLEditor" %>
<%--<%@ Register TagPrefix="FTB" Namespace="FreeTextBoxControls" Assembly="FreeTextBox" %>--%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml" lang="en" xml:lang="en">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8">

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">
    <link href="../Include/TabContainer.css" type="text/css" rel="stylesheet" />
    <%--<script type="text/javascript" src="../Include/jquery-1.4.2.min.js"></script>

    <script type="text/javascript" src="../Include/animatedcollapse.js"></script>

    <script type="text/javascript">
        var flag = 2;
        for(i=0;i<flag;i++)
        {
            animatedcollapse.addDiv('content'+(i+1), 'fade=0,speed=500,hide=1')
        }

        animatedcollapse.ontoggle=function($, divobj, state)
        { 
        }

        animatedcollapse.init()

    </script>
  <script language="javascript" type="text/javascript">

      $(document).ready(function()
      {
          $('#<%=cmbCategory.ClientID %>').change(
            function()
            {
                var element = $(this);
                //                var totalLength = element.children().length;
                //                if ($(this).attr("disabled") == false) { $(this).attr("disabled", "disabled"); }
            });
      }); 
    </script>--%>

    <script language="javascript" type="text/javascript">
        function validate() {
            //var combo = document.getElementById("cmbCategory_HiddenField").value; // SelectedValue
            //var combo = document.getElementById("cmbCategory_TextBox").value; // SelectedText
            var i = 0;
            var doc = document.forms[0];
            if (doc.cmbCategory.selectedIndex == 0) {
                alert("Please Select Category...");
                document.forms[0].cmbCategory.focus();
                return false;
            }
            if (doc.cmbBrand.selectedIndex == 0) {
                alert("Please Select Brand...");
                document.forms[0].cmbBrand.focus();
                return false;
            }
            if (Trim(doc.txtProductName.value) == "") {
                alert("Please Enter Product Name.");
                document.forms[0].txtProductName.focus();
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
            for (i = 0; i < doc.HdnCount.value; i++) {
                var ObjAddOn = document.getElementById("ObjAddOn_" + i.toString());
                if (ObjAddOn.getAttribute("Validation") == 'Y') {
                    if (ObjAddOn.getAttribute("DataType") == 'TT' || ObjAddOn.getAttribute("DataType") == 'TN') {
                        if (ObjAddOn.value == "") {
                            alert("Please Enter " + ObjAddOn.getAttribute("Label") + "...");
                            ObjAddOn.focus();
                            return false;
                        }
                        if (IsNumber(ObjAddOn.value) == false && ObjAddOn.getAttribute("DataType") == 'TN') {
                            alert("Please Enter Numeric Value For " + ObjAddOn.getAttribute("Label") + "...");
                            ObjAddOn.focus();
                            return false;
                        }
                    }
                    if (ObjAddOn.getAttribute("DataType") == 'TD') {
                        if (ObjAddOn.selectedIndex == 0) {
                            alert("Please Select " + ObjAddOn.getAttribute("Label") + "...");
                            ObjAddOn.focus();
                            return false;
                        }
                    }
                }
            }
            return true;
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
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('cmbCategory').focus();">
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager runat="Server" EnablePartialRendering="true" ID="ScriptManager1" />
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Always">
        <ContentTemplate>
            <table class="tablebg" id="Table15" cellspacing="1" cellpadding="1" width="99%" align="center"
                border="0">
                <tr>
                    <td class="tablebg" colspan="2">
                        <b>Product Details</b>
                    </td>
                </tr>
                <tr class="tableInnerTr" align="right">
                    <td width="20%">
                        Category*&nbsp;
                    </td>
                    <td valign="top">
                        <table class="tablebg" id="tbl2" runat="server" width="100%" border="0" align="right"
                            valign="top" cellpadding="0" cellspacing="0">
                            <tr valign="top">
                                <td align="left" valign="top" class="tableInnerTr">
                                    <asp:DropDownList ID="cmbCategory" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbCategory_SelectedIndexChanged">
                                    </asp:DropDownList>
                                    &nbsp;<asp:ImageButton ID="ImgBtnCategory" runat="server" AlternateText="Click For Refresh"
                                        BorderWidth="0px" ImageUrl="../Images/refresh-icon.gif" OnClientClick="" OnClick="ImgBtnCategory_Click" />
                                </td>
                                <td align="right" valign="top" class="tableInnerTr">
                                    &nbsp;<asp:CheckBox ID="chkStatus" runat="server" Text=" Active" Checked="true" CssClass="chkTxt"
                                        OnCheckedChanged="chkStatus_CheckedChanged" AutoPostBack="true" />
                                    &nbsp;
                                </td>
                            </tr>
                        </table>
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
                        Sub Category&nbsp;
                    </td>
                    <td valign="top">
                        <asp:DropDownList ID="cmbSubCategory" runat="server">
                            <asp:ListItem Value="0">Select SubCategory</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr class="tableInnerTr">
                    <td valign="middle" align="right">
                        Brand Name*&nbsp;
                    </td>
                    <td valign="top">
                        <asp:DropDownList ID="cmbBrand" runat="server">
                        </asp:DropDownList>
                        &nbsp;&nbsp;<asp:ImageButton ID="ImgbtnBrand" runat="server" AlternateText="Click For Refresh"
                            BorderWidth="0px" ImageUrl="../Images/refresh-icon.gif" OnClick="ImgbtnBrand_Click" />
                    </td>
                </tr>
                <tr class="tableInnerTr">
                    <td valign="middle" align="right">
                        <asp:Label ID="LblProduct1" runat="server" Text="Product Name*"></asp:Label>&nbsp;
                    </td>
                    <td valign="top">
                        <table class="tablebg" id="tbl3" runat="server" width="100%" border="0" valign="top"
                            cellpadding="0" cellspacing="0">
                            <tr valign="top" class="tableInnerTr">
                                <td valign="top" width="360px">
                                    <asp:TextBox ID="txtProductName" runat="server" MaxLength="100" Width="350px"></asp:TextBox>
                                </td>
                                <td valign="top" width="150px">
                                    Code &nbsp;<asp:TextBox ID="txtProductCode" runat="server" Width="100px" MaxLength="15"></asp:TextBox>
                                </td>
                                <td valign="top">
                                    &nbsp;
                                    <asp:DropDownList ID="cmbUnit" runat="server">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr class="tableInnerTr">
                    <td valign="middle" align="right">
                        Price&nbsp;
                    </td>
                    <td valign="top">
                        <table class="tablebg" id="Table1" runat="server" width="100%" border="0" valign="top"
                            cellpadding="0" cellspacing="0">
                            <tr valign="top" class="tableInnerTr">
                                <td valign="top" width="110px">
                                    <asp:TextBox ID="txtPrice" runat="server" MaxLength="10" Width="110px" CssClass="numinput"></asp:TextBox>
                                    &nbsp;
                                </td>
                                <td valign="top">
                                    <asp:DropDownList ID="cmbCurrency" runat="server">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr class="tableInnerTr" id="TRWeight" runat="server">
                    <td valign="middle" align="right">
                        Net Weight&nbsp;
                    </td>
                    <td valign="top">
                        <table class="tablebg" id="Table2" runat="server" width="100%" border="0" valign="top"
                            cellpadding="0" cellspacing="0">
                            <tr valign="top" class="tableInnerTr">
                                <td valign="top" width="110px">
                                    <asp:TextBox ID="txtNetWeight" runat="server" MaxLength="10" Width="110px" CssClass="numinput"></asp:TextBox>
                                    &nbsp;
                                </td>
                                <td valign="top" width="100px" align="right">
                                    Gross Weight&nbsp;
                                </td>
                                <td valign="top">
                                    <asp:TextBox ID="txtGrossWeight" runat="server" MaxLength="10" Width="110px" CssClass="numinput"></asp:TextBox>
                                    &nbsp;
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr class="tableInnerTr">
                    <td valign="top" align="right">
                        <asp:Label ID="LblProduct2" Text="Description" runat="server"></asp:Label>&nbsp;
                    </td>
                    <td valign="top">
                        <asp:TextBox ID="txtDescription" runat="server" MaxLength="250" Rows="2" TextMode="MultiLine"
                            Width="100%"></asp:TextBox>
                    </td>
                </tr>
                <asp:Panel ID="pnlControl" runat="server">
                </asp:Panel>
                <tr class="tableInnerTr">
                    <td colspan="2">
                        <asp:TabContainer ID="TabContainer1" runat="server" CssClass="tabCont" ActiveTabIndex="0">
                            <asp:TabPanel ID="Tbhead" runat="server">
                                <HeaderTemplate>
                                    Details/Features
                                </HeaderTemplate>
                                <ContentTemplate>
                                    <table>
                                        <tr>
                                            <td>
                                                <HTMLEditor:Editor runat="server" ID="txtProductDetails" Height="300px" AutoFocus="true"
                                                    Width="100%" />
                                            </td>
                                        </tr>
                                    </table>
                                </ContentTemplate>
                            </asp:TabPanel>
                            <asp:TabPanel ID="Tbhead1" runat="server" Visible="false">
                                <HeaderTemplate>
                                    <asp:Label ID="lbltabhead1" runat="server" Text=""></asp:Label>
                                </HeaderTemplate>
                                <ContentTemplate>
                                    <table>
                                        <tr>
                                            <td>
                                                <HTMLEditor:Editor runat="server" ID="txtProductDetails1" Height="300px" AutoFocus="true"
                                                    Width="100%" />
                                            </td>
                                        </tr>
                                    </table>
                                </ContentTemplate>
                            </asp:TabPanel>
                            <asp:TabPanel ID="Tbhead2" runat="server" Visible="false">
                                <HeaderTemplate>
                                    <asp:Label ID="lbltabhead2" runat="server" Text=""></asp:Label>
                                </HeaderTemplate>
                                <ContentTemplate>
                                    <table>
                                        <tr>
                                            <td>
                                                <HTMLEditor:Editor runat="server" ID="txtProductDetails2" Height="300px" AutoFocus="true"
                                                    Width="100%" />
                                            </td>
                                        </tr>
                                    </table>
                                </ContentTemplate>
                            </asp:TabPanel>
                            <asp:TabPanel ID="Tbhead3" runat="server" Visible="false">
                                <HeaderTemplate>
                                    <asp:Label ID="lbltabhead3" runat="server" Text=""></asp:Label>
                                </HeaderTemplate>
                                <ContentTemplate>
                                    <table>
                                        <tr>
                                            <td>
                                                <HTMLEditor:Editor runat="server" ID="txtProductDetails3" Height="300px" AutoFocus="true"
                                                    Width="100%" />
                                            </td>
                                        </tr>
                                    </table>
                                </ContentTemplate>
                            </asp:TabPanel>
                            <asp:TabPanel ID="Tbhead4" runat="server" Visible="false">
                                <HeaderTemplate>
                                    <asp:Label ID="lbltabhead4" runat="server" Text=""></asp:Label>
                                </HeaderTemplate>
                                <ContentTemplate>
                                    <table>
                                        <tr>
                                            <td>
                                                <HTMLEditor:Editor runat="server" ID="txtProductDetails4" Height="300px" AutoFocus="true"
                                                    Width="100%" />
                                            </td>
                                        </tr>
                                    </table>
                                </ContentTemplate>
                            </asp:TabPanel>
                            <asp:TabPanel ID="Tbhead5" runat="server" Visible="false">
                                <HeaderTemplate>
                                    <asp:Label ID="lbltabhead5" runat="server" Text=""></asp:Label>
                                </HeaderTemplate>
                                <ContentTemplate>
                                    <table>
                                        <tr>
                                            <td>
                                                <HTMLEditor:Editor runat="server" ID="txtProductDetails5" Height="300px" AutoFocus="true"
                                                    Width="100%" />
                                            </td>
                                        </tr>
                                    </table>
                                </ContentTemplate>
                            </asp:TabPanel>
                        </asp:TabContainer>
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
    </asp:UpdatePanel>
    <asp:HiddenField ID="HdnCount" runat="server" Value="0" />
    <asp:HiddenField ID="HdnAddOnDetailsId" runat="server" Value="0" />
    <%--<table class="tablebg" id="Table2" cellspacing="1" cellpadding="1" width="99%" align="center"
        border="0">
        <tr class="tableInnerTr">
            <td>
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
                    <HTMLEditor:Editor runat="server" Id="txtProductDetails" Height="300px" AutoFocus="true" Width="100%" />
                    <FTB:FreeTextBox ID="txtProductDetails" runat="Server" Text="" Width="100%" Height="200px"
                        EnableHtmlMode="False" />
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
    </table>--%>
    </form>
</body>
</html>
