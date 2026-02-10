<%@ page language="C#" autoeventwireup="true" inherits="Management_ProductClassificationSearch, App_Web_productclassificationsearch.aspx.ae4f2567" enableEventValidation="false" viewStateEncryptionMode="Never" %>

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
				if (doc.cmbSearch.selectedIndex != 0) 
				{
					if (Trim(doc.txtSearch.value) == "") 
				    {
					    alert("Please Enter Search Criteria...");
					    document.forms[0].txtSearch.focus()
					    return false;
				    }
				}
				else
				{
					return true;
				}
			 }
			 function ClearSearchText()
			 {
			    var doc = document.forms[0];
			    if (doc.cmbSearch.selectedIndex == 0) 
				{
			        doc.txtSearch.value="";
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
    </script>

</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0">
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePartialRendering="true" />
    <table id="tblMain" cellspacing="0" cellpadding="0" width="100%" align="center">
        <tr>
            <td valign="top" align="center">
                <table class="tablebg" id="tblSearch" cellspacing="1" cellpadding="1" width="99%"
                    align="center" border="0">
                    <tr class="tablebg">
                        <td class="tablebg" colspan="3">
                            <b>Search
                                <%=Session["SearchName"]%></b>
                        </td>
                    </tr>
                    <tr class="tableInnerTr">
                        <td width="20%" align="right">
                            Filter&nbsp;
                        </td>
                        <td>
                            <asp:DropDownList ID="cmbSearch" runat="server" onChange="BlankBox();">
                                <asp:ListItem Value="0">Search Option</asp:ListItem>
                            </asp:DropDownList>
                            &nbsp;&nbsp;
                            <asp:TextBox ID="txtSearch" runat="server" MaxLength="50" Width="204px"></asp:TextBox>
                        </td>
                    </tr>
                    <asp:Panel ID="pnlStstus" runat="server" Visible="false">
                        <tr class="tableInnerTr">
                            <td width="20%" align="right">
                                Status&nbsp;
                            </td>
                            <td>
                                <asp:DropDownList ID="cmbStatus" runat="server">
                                    <asp:ListItem Value="2">Both</asp:ListItem>
                                    <asp:ListItem Value="0">Active</asp:ListItem>
                                    <asp:ListItem Value="1">Not Active</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                        </tr>
                    </asp:Panel>
                    <tr class="tableInnerTr">
                        <td width="20%" align="right">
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
                                            <%=Session["SearchName"]%></b>&nbsp;<strong>[Records Found :
                                                <asp:Label ID="lblRecCount" runat="server" CssClass="MSGRecCount"></asp:Label>]</strong>
                                        </font>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="tableInnerTr" align="center">
                                        <asp:GridView ID="GVSearch" Width="100%" runat="server" CellPadding="0" CellSpacing="0"
                                            AllowSorting="True" AutoGenerateColumns="False" AlternatingRowStyle-CssClass="DGR_ALTERNATE"
                                            RowStyle-CssClass="DGR_ITEM" HeaderStyle-CssClass="DGR_HEADER" AllowPaging="True"
                                            OnPageIndexChanging="ChangePage" OnSorting="SortRecords" OnRowDataBound="ItemDataBound">
                                            <Columns>
                                                <asp:TemplateField HeaderStyle-CssClass="DGR_HEADER">
                                                    <HeaderTemplate>
                                                        <asp:CheckBox ID="chkAll" onclick="javascript:SelectAllCheckboxes(this);" runat="server"
                                                            AutoPostBack="false" ToolTip="Select/Deselect All"></asp:CheckBox>
                                                    </HeaderTemplate>
                                                    <ItemTemplate>
                                                        <asp:CheckBox ID="chkRecordId" runat="server"></asp:CheckBox>
                                                    </ItemTemplate>
                                                    <ItemStyle HorizontalAlign="Center" Width="10px" />
                                                    <HeaderStyle HorizontalAlign="Center" Width="10px" />
                                                </asp:TemplateField>
                                                <asp:BoundField DataField="ProductId" HeaderText="ProductId">
                                                    <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                    <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                </asp:BoundField>
                                                <asp:BoundField DataField="ProductCode" HeaderText="Product Code" SortExpression="ProductCode"
                                                    ReadOnly="True" ItemStyle-Width="10%"></asp:BoundField>
                                                <asp:BoundField DataField="ProductName" HeaderText="Product Name" SortExpression="ProductName"
                                                    ReadOnly="True" ItemStyle-Width="30%"></asp:BoundField>
                                                <asp:BoundField DataField="CategoryName" HeaderText="Category Name" SortExpression="CategoryName"
                                                    ReadOnly="True" ItemStyle-Width="20%"></asp:BoundField>
                                                <asp:BoundField DataField="SubCategoryName" HeaderText="SubCategory Name" SortExpression="SubCategoryName"
                                                    ReadOnly="True" ItemStyle-Width="15%"></asp:BoundField>
                                                <asp:BoundField DataField="BrandName" HeaderText="Brand Name" SortExpression="BrandName"
                                                    ReadOnly="True" ItemStyle-Width="15%"></asp:BoundField>
                                                <asp:BoundField DataField="ProductStatus" HeaderText="Status" SortExpression="ProductStatus"
                                                    ReadOnly="True" ItemStyle-Width="15%"></asp:BoundField>
                                                <asp:TemplateField HeaderStyle-CssClass="DGR_HEADER" HeaderText="Tracks">
                                                    <ItemStyle Width="20%" HorizontalAlign="Center"></ItemStyle>
                                                    <ItemTemplate>
                                                        <asp:HyperLink ID="Feature" runat="server" Text='Edit' NavigateUrl='<%# "ClassificationAddOnManage.aspx?AddonType=1&PId=" + DataBinder.Eval(Container.DataItem,"ProductId") + "&PgAccess=" + Session["PgAccess"].ToString() + "&SearchName=" + Session["SearchName"].ToString() %>'
                                                            onClick="window.open (this.href, 'popupwindow', 'width=600,height=600,top=10,left=50,scrollbars=yes,resizable=no'); return false;">
                                                        </asp:HyperLink>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <%--<asp:TemplateField HeaderStyle-CssClass="DGR_HEADER" HeaderText="Tracks">
                                                    <ItemStyle Width="20%" HorizontalAlign="Center"></ItemStyle>
                                                    <ItemTemplate>
                                                        <asp:HyperLink ID="Feature" runat="server" Text='Edit' NavigateUrl='<%#"ClassificationAddOnManage.aspx?AddonType=1&PgAccess=''&PId=" + DataBinder.Eval(Container.DataItem,"ProductId")%>'
                                                            onClick="window.open (this.href, 'popupwindow', 'width=600,height=600,top=10,left=50,scrollbars=yes,resizable=no'); return false;">
                                                        </asp:HyperLink>
                                                    </ItemTemplate>
                                                </asp:TemplateField>--%>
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
                        </asp:Panel>
                    </ContentTemplate>
                    <Triggers>
                        <asp:AsyncPostBackTrigger ControlID="BtnSearch" EventName="Click" />
                    </Triggers>
                </asp:UpdatePanel>
            </td>
        </tr>
    </table>
    </form>
</body>
</html>
