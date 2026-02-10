<%@ page language="C#" autoeventwireup="true" inherits="SerialNoManage, App_Web_serialnomanage.aspx.ae4f2567" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript">
        function validateSearch()
        {
            var doc = document.forms[0];

            if (doc.cmbSrNoType.selectedIndex == 0)
            {
                alert("Please Select SrNo. Type...");
                return false;
            }
            if (doc.cmbSearch != null)
            {
                if (doc.cmbSearch.selectedIndex != 0)
                {
                    if (Trim(doc.txtSearch.value) == "")
                    {
                        alert("Please Enter Search Criteria...");
                        document.forms[0].txtSearch.focus()
                        return false;
                    }
                }
            } 
            if (doc.cmbFilter != null)
            {
                if (doc.cmbFilter.selectedIndex == 0)
                {

                    alert("Please Select Filter...");
                    document.forms[0].cmbFilter.focus()
                    return false;

                }
            }
            else
            {
                return true;
            }
        }
        function BlankBox()
        {
            var doc = document.forms[0];
            if (doc.cmbSearch.selectedIndex == 0)
            {
                doc.txtSearch.value = "";
            }
        }
        function PressEnterKey()
        {
            if (event.keyCode == 13)
            {
                event.cancelBubble = true;
                event.returnValue = false;
                document.forms[0].BtnSearch.click();
            }
        }

        function ProductSelected(source, eventArgs)
        {
            var doc = document.forms[0];
            doc.hdnProductId.value = eventArgs.get_value();
        } 
    </script>

    <style>
        .autocomplete_completionListElement
        {
            visibility: hidden;
            margin: 0px !important;
            background-color: inherit;
            color: black;
            border: solid 1px gray;
            cursor: pointer;
            text-align: left;
            list-style-type: none;
            font-family: Verdana;
            font-size: 11px;
            padding: 0;
        }
        /* AutoComplete highlighted item */.autocomplete_highlightedListItem
        {
            background-color: #ffff99;
            color: black;
            padding: 1px;
        }
        /* AutoComplete item */.autocomplete_listItem
        {
            background-color: window;
            color: windowtext;
            padding: 1px;
        }
    </style>
</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0">
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
    </asp:ToolkitScriptManager>
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <asp:HiddenField ID="HdnUserId" runat="server" Value="0" />
            <table id="tblMain" cellspacing="0" cellpadding="0" width="100%" align="center">
                <tr>
                    <td valign="top" align="center">
                        <table class="tablebg" id="tblSearch" cellspacing="1" cellpadding="1" width="99%"
                            align="center" border="0">
                            <tr class="tablebg">
                                <td class="tablebg" colspan="2">
                                    <b>Search
                                        <%=Session["SearchName"]%></b>
                                </td>
                            </tr>
                            <tr class="tableInnerTr" height="10px">
                                <td width="16%" align="right">
                                    Select Type&nbsp;
                                </td>
                                <td>
                                    <asp:DropDownList ID="cmbSrNoType" AutoPostBack="true" runat="server" OnSelectedIndexChanged="cmbSrNoType_SelectedIndexChanged">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr class="tableInnerTr" id="TrFilter" runat="server">
                                <td width="20%" align="right">
                                    Filter&nbsp;
                                </td>
                                <td>
                                    <asp:DropDownList ID="cmbSearch" runat="server" onChange="BlankBox();" >
                                        <asp:ListItem Value="0">Search Option</asp:ListItem>
                                    </asp:DropDownList>
                                    &nbsp;&nbsp;
                                    <asp:TextBox ID="txtSearch" runat="server" MaxLength="50" Width="204px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr class="tableInnerTr" id="TrProductFilter" visible="false" runat="server">
                                <td width="20%" align="right">
                                    Filter
                                </td>
                                <td>
                                    <asp:DropDownList ID="cmbFilter" runat="server">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr class="tableInnerTr" id="trProduct" runat="server" visible="false">
                                <td width="20%" align="right">
                                    Product Name
                                </td>
                                <td>
                                    <asp:HiddenField runat="server" ID="hdnProductId" Value="" />
                                    <asp:TextBox runat="server" ID="txtProductname" Width="99%" autocomplete="off" OnTextChanged="txtProductname_TextChanged"
                                        AutoPostBack="true" />
                                    <asp:AutoCompleteExtender runat="server" BehaviorID="AutoCompleteExAccount" ID="AutoCompleteExtender1"
                                        TargetControlID="txtProductname" ServicePath="AutoComplete.asmx" ServiceMethod="GetProductList"
                                        MinimumPrefixLength="1" CompletionInterval="10" EnableCaching="true" CompletionSetCount="1000"
                                        CompletionListCssClass="autocomplete_completionListElement" CompletionListItemCssClass="autocomplete_listItem"
                                        CompletionListHighlightedItemCssClass="autocomplete_highlightedListItem" DelimiterCharacters=""
                                        OnClientItemSelected="ProductSelected" ShowOnlyCurrentWordInCompletionListItem="true"
                                        UseContextKey="true">
                                        <Animations>
                                                                    <OnShow>
                                                                    <Sequence>
                                                                     <%-- Make the completion list transparent and then show it --%>
                                                                     <OpacityAction Opacity="0" />
                                                                     <HideAction Visible="true" />
                                                                
                                                                        <%--Cache the original size of the completion list the first time
                                                                         the animation is played and then set it to zero --%>
                                                                         <ScriptAction Script="
                                                                         // Cache the size and setup the initial size
                                                                            var behavior = $find('AutoCompleteExAccount');
                                                                         if (!behavior._height) {
                                                                        var target = behavior.get_completionList();
                                                                        behavior._height = target.offsetHeight - 2;
                                                                        target.style.height = '0px';
                                                                          }" />
                                                                
                                                                     <%-- Expand from 0px to the appropriate size while fading in --%>
                                                                     <Parallel Duration=".4">
                                                                    <FadeIn />
                                                                    <Length PropertyKey="height" StartValue="0" EndValueScript="$find('AutoCompleteExAccount')._height" />
                                                                </Parallel>
                                                            </Sequence>
                                                        </OnShow>
                                                        <OnHide>
                                                        <%-- Collapse down to 0px and fade out --%>
                                                        <Parallel Duration=".4">
                                                            <FadeOut />
                                                            <Length PropertyKey="height" StartValueScript="$find('AutoCompleteExAccount')._height" EndValue="0" />
                                                        </Parallel>
                                                        </OnHide>
                                        </Animations>
                                    </asp:AutoCompleteExtender>
                                </td>
                            </tr>
                            <tr class="tableInnerTr" id="trClass" runat="server" visible="false">
                                <td width="20%" align="right">
                                    Classification
                                </td>
                                <td>
                                    <asp:DropDownList runat="server" ID="cmbClassification">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="16%" align="right">
                                    No. Of Record Per Page&nbsp;
                                </td>
                                <td>
                                    <asp:TextBox ID="txtRecord" runat="server" CssClass="numinput" Width="40px" MaxLength="3">15</asp:TextBox>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td align="center" colspan="2">
                                    <asp:Button ID="BtnSearch" runat="server" CssClass="submit" Height="25px" Width="80px"
                                        Text="Search" BorderWidth="0px" OnClick="BtnSearch_Click"></asp:Button>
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
                        <asp:UpdatePanel ID="UpdatePanelSearchEntry" runat="server" UpdateMode="Conditional">
                            <ContentTemplate>
                                <asp:Panel ID="PanelSearchEntry" runat="server" Visible="False" Width="100%">
                                    <table class="tablebg" id="Table1" cellspacing="1" cellpadding="1" width="99%" border="0">
                                        <tr>
                                            <td class="GRIDTITLE" align="center" style="height: 15px">
                                                <font size="2"><b>Manage Existing
                                                    <%=Session["SearchName"]%></b>&nbsp;<strong>[Records Found :<asp:Label ID="lblRecCount"
                                                        runat="server" CssClass="MSGRecCount"></asp:Label>]</strong> </font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="tableInnerTr" align="center">
                                                <asp:GridView ID="GVSearch" Width="100%" runat="server" CellPadding="0" CellSpacing="0"
                                                    AutoGenerateColumns="False" AlternatingRowStyle-CssClass="DGR_ALTERNATE" AutoGenerateEditButton="true"
                                                    RowStyle-CssClass="DGR_ITEM" HeaderStyle-CssClass="DGR_HEADER" AllowPaging="True"
                                                    AllowSorting="true" OnPageIndexChanging="ChangePage" OnSorting="SortRecords"
                                                    OnRowDataBound="ItemDataBound" OnRowCancelingEdit="GVSearch_CancelingEdit" OnRowUpdating="GVSearch_RowUpdated"
                                                    BorderColor="#E0E4EA" HeaderStyle-Height="25px" OnRowEditing="GVSearch_RowEditing">
                                                    <Columns>
                                                    </Columns>
                                                    <RowStyle CssClass="DGR_ITEM" />
                                                    <HeaderStyle CssClass="DGR_HEADER" />
                                                    <AlternatingRowStyle CssClass="DGR_ALTERNATE" />
                                                    <PagerStyle CssClass="DGR_PAGER"></PagerStyle>
                                                    <PagerSettings Position="TopAndBottom" />
                                                </asp:GridView>
                                            </td>
                                        </tr>
                                    </table>
                                    <table class="tablebg" id="tbldelete" cellspacing="1" cellpadding="1" width="99%"
                                        border="0">
                                    </table>
                                </asp:Panel>
                            </ContentTemplate>
                            <Triggers>
                                <asp:AsyncPostBackTrigger ControlID="BtnSearch" EventName="Click" />
                            </Triggers>
                        </asp:UpdatePanel>
                    </td>
                </tr>
            </table>
        </ContentTemplate>
    </asp:UpdatePanel>
    </form>
</body>
</html>
