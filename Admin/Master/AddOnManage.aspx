<%@ page language="C#" autoeventwireup="true" inherits="Master_AddOnManage, App_Web_addonmanage.aspx.34b57aca" enableEventValidation="false" viewStateEncryptionMode="Never" %>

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
			if (Trim(doc.txtAddOnValue.value) == "") 
			{
				alert("Please Enter " + doc.HdnAddOnLabel.value + " ...");
				document.forms[0].txtAddOnValue.focus();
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
    </script>

</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('txtAddOnValue').focus();">
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" />
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Always">
        <ContentTemplate>
            <table id="tblMain" cellspacing="0" cellpadding="0" width="99%" align="center">
                <tr>
                    <td valign="top" align="center">
                        <table width="100%" class="tablebg" cellspacing="1" cellpadding="1">
                            <tr>
                                <th colspan="2" align="left">
                                    <font size="2"><b>Manage
                                        <asp:Label ID="lblHeading" runat="server"></asp:Label>
                                    </b></font><font size="1">(Field Marks with * are required)</font>
                                </th>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    <asp:Label ID="lblAddOnLabel" runat="server"></asp:Label>*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    &nbsp;<asp:TextBox ID="txtAddOnValue" runat="server" Width="255px" MaxLength="255"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" align="center" colspan="2">
                                    <asp:Button ID="BtnSubmit" runat="server" CssClass="submit" Height="25px" Width="80px"
                                        Text="Add" BorderWidth="0px" OnClick="BtnSubmit_Click"></asp:Button>&nbsp;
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
                        <asp:UpdatePanel ID="UpdatePanelSearchEntry" runat="server" UpdateMode="Conditional">
                            <ContentTemplate>
                                <asp:Panel ID="PanelSearchEntry" runat="server" Visible="False" Width="100%">
                                    <table class="tablebg" id="Table1" cellspacing="1" cellpadding="1" width="100%" border="0">
                                        <tr>
                                            <td class="GRIDTITLE" align="center" style="height: 15px">
                                                <font size="2"><b>Manage Existing
                                                    <asp:Label ID="lblGrdHeading" runat="server"></asp:Label></b>&nbsp;<strong>[Records
                                                        Found :<asp:Label ID="lblRecCount" runat="server" CssClass="MSGRecCount"></asp:Label>]</strong>
                                                </font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="tableInnerTr" align="center">
                                                <asp:Panel ID="pnlGrid" runat="server" Width="100%" Height="200px" ScrollBars="Auto">
                                                    <asp:GridView ID="GVAddOn" Width="100%" runat="server" CellPadding="0"
                                                        CellSpacing="0" AllowSorting="True" AutoGenerateColumns="False" AlternatingRowStyle-CssClass="DGR_ALTERNATE"
                                                        RowStyle-CssClass="DGR_ITEM" HeaderStyle-CssClass="DGR_HEADER" AllowPaging="false" OnRowDeleting="EditAddOn"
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
                                                                <ItemStyle HorizontalAlign="Center" />
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderStyle-CssClass="DGR_HEADER" HeaderImageUrl="../Images/edit_record-Head.gif"
                                                                ItemStyle-Width="20">
                                                                <ItemTemplate>
                                                                    <asp:ImageButton ID="IMGBtn1" runat="server" CommandName="Delete" AlternateText="Click For Edit Record"
                                                                        ImageUrl="../Images/edit_record.gif" BorderWidth="0"></asp:ImageButton>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:BoundField DataField="AddonValue" HeaderText="" SortExpression="AddonValue"
                                                                ReadOnly="True" ItemStyle-Width="97%"></asp:BoundField>
                                                        </Columns>
                                                        <RowStyle CssClass="DGR_ITEM" />
                                                        <HeaderStyle CssClass="DGR_HEADER" />
                                                        <AlternatingRowStyle CssClass="DGR_ALTERNATE" />
                                                        <PagerStyle CssClass="DGR_PAGER"></PagerStyle>
                                                        <PagerSettings Position="TopAndBottom" />
                                                    </asp:GridView>
                                                </asp:Panel>
                                            </td>
                                        </tr>
                                    </table>
                                    <table class="tablebg" id="tbldelete" cellspacing="1" cellpadding="1" width="100%"
                                        border="0">
                                        <tr>
                                            <td class="tableInnerTr" align="center">
                                                <asp:Button ID="btnDelete" runat="server" BorderWidth="0px" CssClass="submit" Height="26px"
                                                    Text="Delete" Width="80px" OnClick="btnDelete_Click" />
                                            </td>
                                        </tr>
                                    </table>
                                </asp:Panel>
                            </ContentTemplate>
                            <Triggers>
                                <asp:AsyncPostBackTrigger ControlID="BtnSubmit" EventName="Click" />
                            </Triggers>
                        </asp:UpdatePanel>
                    </td>
                </tr>
            </table>
        </ContentTemplate>
    </asp:UpdatePanel>
    <asp:HiddenField ID="HdnAddOnLabel" Value="" runat="server" />
    <asp:HiddenField ID="HdnAddOnAllValue" Value="" runat="server" />
    </form>
</body>
</html>
