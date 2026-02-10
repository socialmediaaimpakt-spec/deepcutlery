<%@ page language="C#" autoeventwireup="true" inherits="Admin_ImageManagementSearch, App_Web_imagemanagementsearch.aspx.ae4f2567" enableEventValidation="false" viewStateEncryptionMode="Never" %>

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
			 function PressEnterKey() 
		     {             
			    if (event.keyCode == 13) 
			    {                    
				    event.cancelBubble = true;             
				    event.returnValue = false;            
				    document.forms[0].BtnSearch.click();    
			    }   
     	    } 
			 function ImageView(ImagePath)
				{			
	    			var url = "../ImageView.aspx?IMGNM=" + ImagePath ;
					var Details = window.open(url, '', 'toolbar=0,scrollbars=1,location=0,menubar=0,resizable=0,status=1,width=650,height=525,top=10,left=10');
				}
    </script>

</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0">
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
    </asp:ToolkitScriptManager>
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
                    <tr class="tableInnerTr">
                        <td width="20%" align="right">
                            Filter&nbsp;
                        </td>
                        <td>
                            <asp:DropDownList ID="cmbSearch" runat="server">
                                <asp:ListItem Value="0">Search Option</asp:ListItem>
                            </asp:DropDownList>
                            &nbsp;&nbsp;
                            <asp:TextBox ID="txtSearch" runat="server" MaxLength="50" Width="204px"></asp:TextBox>
                        </td>
                    </tr>
                    <tr class="tableInnerTr" height="10px">
                        <td width="16%" align="right">
                            Image Type&nbsp;
                        </td>
                        <td>
                            <asp:DropDownList ID="cmbImageType" runat="server">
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
                                            AllowSorting="True" AutoGenerateColumns="False" AlternatingRowStyle-CssClass="DGR_ALTERNATE"
                                            RowStyle-CssClass="DGR_ITEM" HeaderStyle-CssClass="DGR_HEADER" AllowPaging="True"
                                            OnPageIndexChanging="ChangePage" OnSorting="SortRecords" OnRowDataBound="ItemDataBound"
                                            OnRowCancelingEdit="GVSearch_CancelingEdit" OnRowUpdated="GVSearch_RowUpdated"
                                            BorderColor="#E0E4EA" HeaderStyle-Height="25px" OnRowEditing="GVSearch_RowEditing">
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
                                                <asp:TemplateField>
                                                    <EditItemTemplate>
                                                        <asp:ImageButton ID="UpdateTagImageButton" ValidationGroup="UpdateProductValidationGroup"
                                                            runat="server" CommandName="Update" ImageUrl="../Images/Update1.gif" AlternateText="Save Changes" ToolTip="Save Changes"
                                                            ImageAlign="AbsMiddle" />
                                                        <asp:ImageButton ID="CancelUpdateTagImageButton" runat="server" CommandName="Cancel"
                                                            ImageUrl="../Images/Cancel1.gif" AlternateText="Cancel Changes" ToolTip="Cancel Changes" ImageAlign="AbsMiddle" />
                                                    </EditItemTemplate>
                                                    <ItemTemplate>
                                                        <asp:ImageButton ID="EditTagImageButton" runat="server" CommandName="Edit" ImageUrl="../Images/Edit1.gif"
                                                            AlternateText="Edit Caption" ToolTip="Edit Caption" />
                                                    </ItemTemplate>
                                                    <ItemStyle HorizontalAlign="Center" Width="30px" />
                                                </asp:TemplateField>
                                                <asp:BoundField DataField="ImageManagementId" HeaderText="ImageManagementId">
                                                    <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                    <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                </asp:BoundField>
                                                <asp:TemplateField HeaderText="Caption" SortExpression="ImageCaption">
                                                    <EditItemTemplate>
                                                        <asp:TextBox ID="txtImageCaption" runat="server" Text='<%# Bind("ImageCaption") %>'></asp:TextBox>
                                                    </EditItemTemplate>
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblImageCaption" runat="server" Text='<%# Bind("ImageCaption") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <ItemStyle Width="30%" />
                                                </asp:TemplateField>
                                                <asp:BoundField DataField="ImageType" HeaderText="Type" SortExpression="ImageType"
                                                    ReadOnly="True" ItemStyle-Width="20%"></asp:BoundField>
                                                <asp:BoundField DataField="RecordName" HeaderText="Name" SortExpression="RecordName"
                                                    ReadOnly="True" ItemStyle-Width="30%"></asp:BoundField>
                                                <asp:BoundField DataField="ImageFolder" HeaderText="ImageFolder">
                                                    <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                    <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                </asp:BoundField>
                                                <asp:BoundField DataField="ImageName" HeaderText="ImageName">
                                                    <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                    <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                </asp:BoundField>
<%--                                                <asp:BoundField DataField="ProductName" HeaderText="Product Name" SortExpression="ProductName"
                                                    ReadOnly="True" ItemStyle-Width="30%"></asp:BoundField>--%>
                                                <asp:TemplateField HeaderStyle-CssClass="DGR_HEADER" HeaderText="View">
                                                    <ItemTemplate>
                                                        <a target="_blank" href='<%# Eval("ImagePath")%>'>View </a>
                                                    </ItemTemplate>
                                                    <ItemStyle HorizontalAlign="Center" Width="5%"></ItemStyle>
                                                </asp:TemplateField>
                                            </Columns>
                                            <RowStyle CssClass="DGR_ITEM" />
                                            <HeaderStyle CssClass="DGR_HEADER" />
                                            <AlternatingRowStyle CssClass="DGR_ALTERNATE" />
                                            <PagerStyle CssClass="DGR_PAGER"></PagerStyle>
                                            <PagerSettings Position="TopAndBottom" />
                                        </asp:GridView>
                                        <asp:SqlDataSource ID="SQLDS" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                                            SelectCommand="Execute ImageManagementSearch @ImageCaption,@ImageCode" UpdateCommand="Execute ImageManagementUpdate @ImageManagementId,@ImageCaption,@UserId">
                                            <SelectParameters>
                                                <asp:Parameter Name="ImageCaption" DefaultValue=" " Type="String" />
                                                <asp:Parameter Name="ImageCode" DefaultValue=" " Type="String" />
                                            </SelectParameters>
                                            <UpdateParameters>
                                                <asp:Parameter Name="ImageManagementId" />
                                                <asp:Parameter Name="ImageCaption" />
                                                <asp:FormParameter Name="UserId" DefaultValue="0" FormField="HdnUserId" ConvertEmptyStringToNull="true" />
                                            </UpdateParameters>
                                        </asp:SqlDataSource>
                                    </td>
                                </tr>
                            </table>
                            <table class="tablebg" id="tbldelete" cellspacing="1" cellpadding="1" width="99%"
                                border="0">
                                <tr>
                                    <td class="tableInnerTr" align="center">
                                        <asp:Button ID="btnDelete" runat="server" BorderWidth="0px" CssClass="submit" Height="26px"
                                            OnClick="btnDelete_Click" Text="Delete" Width="80px" />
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
