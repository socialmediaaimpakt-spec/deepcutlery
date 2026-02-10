<%@ page language="C#" autoeventwireup="true" inherits="Admin_Master_PlanManage, App_Web_planmanage.aspx.34b57aca" enableEventValidation="false" viewStateEncryptionMode="Never" %>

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
			if (Trim(doc.txtPlanName.value) == "") 
			{
				alert("Please Enter Plan Name...");
				document.forms[0].txtPlanName.focus()
				return false;
			}
			if (Trim(doc.txtPlanDeposit.value) == "" || parseFloat(doc.txtPlanDeposit.value)<=0) 
			{
				alert("Please Enter Plan Deposit...");
				document.forms[0].txtPlanDeposit.focus()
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
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('txtPlanName').focus();">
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
                                    <font size="2"><b>Manage Plan </b></font><font size="1">(Field Marks with * are required)</font>
                                </th>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Plan Name*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtPlanName" runat="server" Width="255px" MaxLength="255"></asp:TextBox>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    Plan Deposit (INR)*&nbsp;
                                </td>
                                <td valign="top">
                                    <asp:TextBox ID="txtPlanDeposit" runat="server" MaxLength="8" Width="110px" CssClass="numInput"></asp:TextBox>&nbsp;
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    Grace Period&nbsp;
                                </td>
                                <td valign="top">
                                    <asp:TextBox ID="txtGracePeriod" runat="server" MaxLength="2" Width="50px" CssClass="numInput"></asp:TextBox>&nbsp;
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Status&nbsp;
                                </td>
                                <td align="left" valign="top" class="tableInnerTr">
                                    <asp:CheckBox ID="chkStatus" runat="server" Text=" Active" Checked="true" CssClass="chkTxt"
                                        AutoPostBack="true" OnCheckedChanged="chkStatus_CheckedChanged" />
                                </td>
                            </tr>
                            <tr>
                                <th colspan="2" align="left">
                                    <font size="2"><b>Plan Fees (INR) Details</b></font>
                                </th>
                            </tr>
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    Month 1&nbsp;
                                </td>
                                <td valign="top">
                                    <table class="tablebg" id="Table1" runat="server" width="100%" border="0" valign="top"
                                        cellpadding="0" cellspacing="0">
                                        <tr valign="top" class="tableInnerTr">
                                            <td valign="top" width="10%">
                                                <asp:TextBox ID="txtMonth1" runat="server" MaxLength="5" Width="60px" CssClass="numinput"></asp:TextBox>&nbsp;
                                            </td>
                                            <td valign="top" align="right" width="8%">
                                                Month 2&nbsp;
                                            </td>
                                            <td valign="top" width="10%">
                                                <asp:TextBox ID="txtMonth2" runat="server" MaxLength="5" Width="60px" CssClass="numinput"></asp:TextBox>
                                            </td>
                                            <td valign="top" align="right" width="8%">
                                                Month 3&nbsp;
                                            </td>
                                            <td valign="top" width="10%">
                                                <asp:TextBox ID="txtMonth3" runat="server" MaxLength="5" Width="60px" CssClass="numinput"></asp:TextBox>
                                            </td>
                                            <td valign="top" align="right" width="8%">
                                                Month 4&nbsp;
                                            </td>
                                            <td valign="top" width="10%">
                                                <asp:TextBox ID="txtMonth4" runat="server" MaxLength="5" Width="60px" CssClass="numinput"></asp:TextBox>
                                            </td>
                                            <td valign="top" align="right" width="8%">
                                                Month 5&nbsp;
                                            </td>
                                            <td valign="top" width="10%">
                                                <asp:TextBox ID="txtMonth5" runat="server" MaxLength="5" Width="60px" CssClass="numinput"></asp:TextBox>
                                            </td>
                                            <td valign="top" align="right" width="8%">
                                                Month 6&nbsp;
                                            </td>
                                            <td valign="top" width="10%">
                                                <asp:TextBox ID="txtMonth6" runat="server" MaxLength="5" Width="60px" CssClass="numinput"></asp:TextBox>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    Month 7&nbsp;
                                </td>
                                <td valign="top">
                                    <table class="tablebg" id="Table2" runat="server" width="100%" border="0" valign="top"
                                        cellpadding="0" cellspacing="0">
                                        <tr valign="top" class="tableInnerTr">
                                            <td valign="top" width="10%">
                                                <asp:TextBox ID="txtMonth7" runat="server" MaxLength="5" Width="60px" CssClass="numinput"></asp:TextBox>&nbsp;
                                            </td>
                                            <td valign="top" align="right" width="8%">
                                                Month 8&nbsp;
                                            </td>
                                            <td valign="top" width="10%">
                                                <asp:TextBox ID="txtMonth8" runat="server" MaxLength="5" Width="60px" CssClass="numinput"></asp:TextBox>
                                            </td>
                                            <td valign="top" align="right" width="8%">
                                                Month 9&nbsp;
                                            </td>
                                            <td valign="top" width="10%">
                                                <asp:TextBox ID="txtMonth9" runat="server" MaxLength="5" Width="60px" CssClass="numinput"></asp:TextBox>
                                            </td>
                                            <td valign="top" align="right" width="8%">
                                                Month 10&nbsp;
                                            </td>
                                            <td valign="top" width="10%">
                                                <asp:TextBox ID="txtMonth10" runat="server" MaxLength="5" Width="60px" CssClass="numinput"></asp:TextBox>
                                            </td>
                                            <td valign="top" align="right" width="8%">
                                                Month 11&nbsp;
                                            </td>
                                            <td valign="top" width="10%">
                                                <asp:TextBox ID="txtMonth11" runat="server" MaxLength="5" Width="60px" CssClass="numinput"></asp:TextBox>
                                            </td>
                                            <td valign="top" align="right" width="8%">
                                                Month 12&nbsp;
                                            </td>
                                            <td valign="top" width="10%">
                                                <asp:TextBox ID="txtMonth12" runat="server" MaxLength="5" Width="60px" CssClass="numinput"></asp:TextBox>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <th align="center">
                                    <font size="2"><b>Plan Category</b></font>
                                </th>
                                <th align="center">
                                    <font size="2"><b>Plan Class</b></font>
                                </th>
                            </tr>
                            <tr class="tableInnerTr">
                                <td colspan="2">
                                    <table class="tablebg" id="Table3" runat="server" width="100%" border="0" valign="top"
                                        cellpadding="0" cellspacing="0">
                                        <tr valign="top" class="tableInnerTr">
                                            <td valign="top" width="50%">
                                                <asp:Panel ID="pnlCategory" runat="server" Width="100%" Height="200px" ScrollBars="Auto">
                                                    <asp:GridView ID="GVCategory" Width="100%" runat="server" CellPadding="0" CellSpacing="0"
                                                        AllowSorting="True" AutoGenerateColumns="False" AlternatingRowStyle-CssClass="DGR_ALTERNATE"
                                                        RowStyle-CssClass="DGR_ITEM" HeaderStyle-CssClass="DGR_HEADER" AllowPaging="false"
                                                        OnRowDataBound="ItemDataBound1">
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
                                                            <asp:BoundField DataField="CategoryId" HeaderText="CategoryId">
                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="CategoryName" HeaderText="Category" ReadOnly="True" ItemStyle-Width="87%">
                                                            </asp:BoundField>
                                                            <asp:TemplateField HeaderText="Qty" ItemStyle-Width="10%">
                                                                <HeaderStyle CssClass="DGR_HEADER" />
                                                                <ItemTemplate>
                                                                    <asp:TextBox ID="txtGQty" Width="98%" CssClass="numInput" MaxLength="5" runat="server"
                                                                        Text='<%# DataBinder.Eval(Container.DataItem, "Qty")%>' onkeyup="CheckGridPageSize(this);">
                                                                    </asp:TextBox>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                        </Columns>
                                                        <RowStyle CssClass="DGR_ITEM" />
                                                        <HeaderStyle CssClass="DGR_HEADER" />
                                                        <AlternatingRowStyle CssClass="DGR_ALTERNATE" />
                                                        <PagerSettings Position="TopAndBottom" />
                                                    </asp:GridView>
                                                </asp:Panel>
                                            </td>
                                            <td valign="top" width="50%">
                                                <asp:Panel ID="pnlClass" runat="server" Width="100%" Height="200px" ScrollBars="Auto">
                                                    <asp:GridView ID="GVClass" Width="100%" runat="server" CellPadding="0" CellSpacing="0"
                                                        AllowSorting="True" AutoGenerateColumns="False" AlternatingRowStyle-CssClass="DGR_ALTERNATE"
                                                        RowStyle-CssClass="DGR_ITEM" HeaderStyle-CssClass="DGR_HEADER" AllowPaging="false"
                                                        OnRowDataBound="ItemDataBound2">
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
                                                            <asp:BoundField DataField="AddonValue" HeaderText="Class" ReadOnly="True" ItemStyle-Width="97%">
                                                            </asp:BoundField>
                                                        </Columns>
                                                        <RowStyle CssClass="DGR_ITEM" />
                                                        <HeaderStyle CssClass="DGR_HEADER" />
                                                        <AlternatingRowStyle CssClass="DGR_ALTERNATE" />
                                                        <PagerSettings Position="TopAndBottom" />
                                                    </asp:GridView>
                                                </asp:Panel>
                                            </td>
                                        </tr>
                                    </table>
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
    <asp:HiddenField ID="HdnPlanCategory" runat="server" Value="" />
    <asp:HiddenField ID="HdnPlanClass" runat="server" Value="" />
    </form>
</body>
</html>
