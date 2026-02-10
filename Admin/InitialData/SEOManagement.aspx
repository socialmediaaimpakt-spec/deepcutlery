<%@ page language="C#" autoeventwireup="true" inherits="Master_ImageManagementManage, App_Web_seomanagement.aspx.4d951001" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script type="text/javascript" language="javascript">
        function validate()
        {
            var doc = document.forms[0];
            var RdbValue = GetRadioButtonValue();
            //var ObjSEOType = document.getElementById("cmbSEOType");
            //var FilterType = ObjSEOType.getAttribute("FilterType" + document.getElementById("cmbSEOType").selectedIndex.toString());
            var FilterType = doc.cmbSEOType.value;
            if (document.getElementById("cmbSEOType").value == 0)
            {
                alert("Please Select SEO Type.");

                document.forms[0].cmbSEOType.focus()
                return false;
            }
            if (FilterType == 'CM' && doc.cmbCategory.selectedIndex == 0)
            {
                alert("Please Select Category.");
                document.forms[0].cmbCategory.focus()

                return false;
            }
            if (FilterType == 'PM' && doc.cmbCategory.selectedIndex == 0)
            {
               
                if (RdbValue == 0)
                {
                    alert("Please Select Category.");
                    document.forms[0].cmbCategory.focus()
                    return false;
                }
                
            }

            if (FilterType == 'SCM' && doc.cmbCategory.selectedIndex == 0)
            {
                alert("Please Select Category.");
                document.forms[0].cmbCategory.focus()
                return false;
            }

            if (FilterType == 'SCM' && doc.cmbLevel.selectedIndex == 0)
            {
                alert("Please Select Sub Category Level.");
                document.forms[0].cmbLevel.focus()
                return false;
            }

            if (FilterType == 'SCM' && doc.cmbSubCategory.selectedIndex == 0)
            {
                alert("Please Select Sub Category.");
                document.forms[0].cmbSubCategory.focus()
                return false;
            }
            if (FilterType == 'PM' && doc.cmbProduct.selectedIndex == 0)
            {
                if (RdbValue == 0)
                {
                    alert("Please Select Product.");
                    document.forms[0].cmbProduct.focus()
                    return false;
                }
            }

            if (FilterType == 'BM' && doc.cmbBrand.selectedIndex == 0)
            {
                alert("Please Select Brand.");
                document.forms[0].cmbBrand.focus()
                return false;
            }
            if (FilterType == 'PM' && RdbValue == 1)
            {
                if (doc.cmbCategory.selectedIndex == 0)
                {
                alert("Please Select Category.");
                document.forms[0].cmbCategory.focus()
                return false;
                }
            }
            if (FilterType == 'PM' && RdbValue == 2)
            {
                if (doc.cmbCategory.selectedIndex == 0)
                {
                    alert("Please Select Category.");
                    document.forms[0].cmbCategory.focus()
                    return false;
                }
                if (doc.cmbSubCategory.selectedIndex == 0)
                {
                    alert("Please Select Sub Category.");
                    document.forms[0].cmbSubCategory.focus()
                    return false;
                }
            }
            if (doc.TRURL != null)
            {
                if (Trim(doc.txtUrl.value) == "")
                {
                    alert("Please Enter URL.");
                    document.forms[0].txtUrl.focus();
                    return false;
                }
            }
            if (Trim(doc.txtTitle.value) == "")
            {
                alert("Please Enter Title.");
                document.forms[0].txtTitle.focus();
                return false;
            }

            if (Trim(doc.txtKeyWords.value) == "")
            {
                alert("Please Enter KeyWords.");
                document.forms[0].txtKeyWords.focus();
                return false;
            }


            if (Trim(doc.txtDescription.value) == "")
            {
                alert("Please Enter Description.");
                document.forms[0].txtDescription.focus();
                return false;
            }
            
            else
            {
                return true;
            }
        }
        function GetRadioButtonValue()
        {
            var RB1 = document.getElementById("<%=rdbKeyWords.ClientID%>");
            var radio = RB1.getElementsByTagName("input");

            for (var j = 0; j < radio.length; j++)
            {

                if (radio[j].checked)
                    return(radio[j].value);
            }

        }
    </script>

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
                                    <b>SEO Management Details</b>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    Select SEO Type*&nbsp;
                                </td>
                                <td valign="top">
                                    <asp:DropDownList ID="cmbSEOType" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbSEOType_SelectedIndexChanged">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <asp:Panel ID="pnlCategory" runat="server" Visible="false">
                                <tr class="tableInnerTr">
                                    <td width="20%" align="right">
                                        Select Category*&nbsp;
                                    </td>
                                    <td valign="top">
                                        <asp:DropDownList ID="cmbCategory" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbCategory_SelectedIndexChanged">
                                        </asp:DropDownList>
                                    </td>
                                </tr>
                            </asp:Panel>
                            <asp:Panel ID="pnlSubCategoryLevel" runat="server" Visible="false">
                                <tr class="tableInnerTr">
                                    <td width="20%" align="right">
                                        Select Sub Category Level&nbsp;
                                    </td>
                                    <td valign="top">
                                        <asp:DropDownList ID="cmbLevel" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbLevel_SelectedIndexChanged">
                                            <asp:ListItem Value="5">Select Sub Category Level</asp:ListItem>
                                            <asp:ListItem Value="1">Sub Category Level 1</asp:ListItem>
                                            <asp:ListItem Value="2">Sub Category Level 2</asp:ListItem>
                                            <asp:ListItem Value="3">Sub Category Level 3</asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                </tr>
                            </asp:Panel>
                            <asp:Panel ID="pnlSubCategory" runat="server" Visible="false">
                                <tr class="tableInnerTr">
                                    <td width="20%" align="right">
                                        Select Sub Category&nbsp;
                                    </td>
                                    <td valign="top">
                                        <asp:DropDownList ID="cmbSubCategory" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbSubCategory_SelectedIndexChanged">
                                            <asp:ListItem Value="0">Select Sub Category</asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                </tr>
                            </asp:Panel>
                            <asp:Panel ID="pnlProduct" runat="server" Visible="false">
                                <tr class="tableInnerTr">
                                    <td width="20%" align="right">
                                        Select Product*&nbsp;
                                    </td>
                                    <td valign="top">
                                        <asp:DropDownList ID="cmbProduct" runat="server">
                                            <asp:ListItem Value="0">Select Product</asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                </tr>
                                <tr class="tableInnerTr" id="TrKey" runat="server">
                                    <td width="20%" align="right">
                                        Apply Key Words
                                    </td>
                                    <td valign="top">
                                        <asp:RadioButtonList ID="rdbKeyWords" RepeatDirection="Horizontal" CssClass="text"
                                            runat="server">
                                            <asp:ListItem Value="0" Selected="True">None</asp:ListItem>
                                            <asp:ListItem Value="1">Category</asp:ListItem>
                                            <asp:ListItem Value="2">SubCategory</asp:ListItem>
                                        </asp:RadioButtonList>
                                    </td>
                                </tr>
                            </asp:Panel>
                            <asp:Panel ID="pnlBrand" runat="server" Visible="false">
                                <tr class="tableInnerTr">
                                    <td width="20%" align="right">
                                        Select Brand*&nbsp;
                                    </td>
                                    <td valign="top">
                                        <asp:DropDownList ID="cmbBrand" runat="server">
                                            <asp:ListItem Value="0">Select Brand</asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                </tr>
                            </asp:Panel>
                            <asp:Panel ID="PnlEvent" runat="server" Visible="false">
                                <tr class="tableInnerTr">
                                    <td width="20%" align="right">
                                        Select Record*&nbsp;
                                    </td>
                                    <td valign="top">
                                        <asp:DropDownList ID="ddlRecord" runat="server">
                                            <asp:ListItem Value="0">Select Record</asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                </tr>
                            </asp:Panel>
                        </table>
                        <asp:UpdateProgress runat="server" ID="UpdateProgress1" DynamicLayout="true">
                            <ProgressTemplate>
                                <img id="Img1" runat="Server" src="../Images/wait.gif" alt="" />
                                Please wait...
                            </ProgressTemplate>
                        </asp:UpdateProgress>
                    </td>
                </tr>
            </table>
        </ContentTemplate>
    </asp:UpdatePanel>
    <table id="Table1" cellspacing="1" cellpadding="1" width="99%" align="center" class="tablebg">
        <tr id="TRURL" runat="server" class="tableInnerTr" style="display: none">
            <td width="20%" align="right">
                URL*&nbsp;
            </td>
            <td valign="top">
                <asp:TextBox ID="txtUrl" runat="server" MaxLength="500" Width="300px"></asp:TextBox>
            </td>
        </tr>
        <tr class="tableInnerTr">
            <td width="20%" align="right" valign="top">
                Title*&nbsp;
            </td>
            <td valign="top">
                <asp:TextBox ID="txtTitle" runat="server" Height="89px" Width="473px" TextMode="multiline"></asp:TextBox>
            </td>
        </tr>
        <tr class="tableInnerTr">
            <td width="20%" align="right" valign="top">
                KeyWords*&nbsp;
            </td>
            <td valign="top">
                <asp:TextBox ID="txtKeyWords" runat="server" Height="89px" Width="473px" TextMode="multiline"></asp:TextBox>
            </td>
        </tr>
        <tr class="tableInnerTr">
            <td width="20%" align="right" valign="top">
                Description*&nbsp;
            </td>
            <td valign="top">
                <asp:TextBox ID="txtDescription" runat="server" Height="89px" Width="473px" TextMode="multiline"></asp:TextBox>
            </td>
        </tr>
        <tr class="tableInnerTr">
            <td align="center" colspan="2">
                <asp:Button ID="BtnSaveAs" runat="server" CssClass="submit " Width="80px" Height="25px"
                    Text="Save As" BorderWidth="0px" OnClick="BtnSaveAs_Click"></asp:Button>&nbsp;
                <asp:Button ID="BtnSubmit" CssClass="submit" runat="server" Height="25px" Width="80px"
                    Text="Save" OnClick="BtnSubmit_Click"></asp:Button>&nbsp;
                <asp:Button ID="BtnReset" runat="server" CssClass="submit" Height="25px" Width="80px"
                    Text="Reset" BorderWidth="0px" OnClick="BtnReset_Click"></asp:Button>
            </td>
        </tr>
    </table>
    </form>
</body>
</html>
