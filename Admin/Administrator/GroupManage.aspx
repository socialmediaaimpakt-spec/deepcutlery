<%@ page language="C#" autoeventwireup="true" inherits="Admin_GroupManage, App_Web_groupmanage.aspx.ebdf8685" enableEventValidation="false" viewStateEncryptionMode="Never" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..::  ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript">
		function validate(spanChk) 
		{
			var doc = document.forms[0];
			var theBox=spanChk;
			var elm=theBox.form.elements;
			var strIf = "NO";
			if (Trim(doc.txtGroupName.value) == "") 
			{
				alert("Please Enter Group Name...");
				document.forms[0].txtGroupName.focus()
				return false;
			}
			for(i=0;i<elm.length;i++)
			{
				if(elm[i].type=="checkbox" && elm[i].id!="chkAll")
				{
					if(elm[i].checked==true)
					{
						strIf = "YES";
						break;
					}
				}
			}
			if(Trim(strIf) == "NO")
			{
				alert("Select Atleast One Permission For Group " + Trim(doc.txtGroupName.value) + " !");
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
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('txtGroupName').focus();">
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" />
    <table id="tblMain" cellspacing="0" cellpadding="0" width="99%" align="center">
        <tr>
            <td valign="top" align="center">
                <table width="100%" border="0" cellspacing="0" cellpadding="0" align="center">
                    <tr>
                        <td>
                            <table width="100%" class="tablebg" cellspacing="1" cellpadding="1">
                                <tr>
                                    <th colspan="2" align="left">
                                        <font size="2"><b>Manage Group </b></font><font size="1">(Field Marks with * are required)</font>
                                    </th>
                                </tr>
                                <tr>
                                    <td class="tableInnerTr" width="20%" align="right">
                                        Group Name*&nbsp;
                                    </td>
                                    <td class="tableInnerTr" width="80%">
                                        <asp:TextBox ID="txtGroupName" runat="server" Width="255px" MaxLength="50"></asp:TextBox>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </table>
                <br />
                <table class="tablebg" id="Table2" cellspacing="1" cellpadding="3" width="99%" align="center"
                    border="0">
                    <tr>
                        <td style="height: 27px" align="center" class="GRIDTITLE">
                            <font size="2"><b>Manage
                                <asp:Label ID="lblgroup" runat="server"></asp:Label>
                                Groups Access Rights</b> </font>
                            <br />
                            <asp:CheckBox ID="chkAll" onclick="javascript:SelectAllCheckboxes(this);" runat="server"
                                AutoPostBack="false" ToolTip="Select/Deselect All"></asp:CheckBox>
                            <strong>Select / Deselect All</strong>
                        </td>
                    </tr>
                    <tr>
                        <td class="tableInnerTr" valign="top" align="center">
                            <asp:Panel runat="server" ID="pnlContainer" ScrollBars="Auto" Height="250px" Width="100%">
                                <asp:GridView ID="GVAccess" Width="100%" runat="server" CellPadding="0" CellSpacing="0"
                                    AllowSorting="True" AutoGenerateColumns="False" AlternatingRowStyle-CssClass="DGR_ALTERNATE"
                                    RowStyle-CssClass="DGR_ITEM" HeaderStyle-CssClass="DGR_HEADER" OnSorting="SortRecords"
                                    OnRowDataBound="ItemDataBound">
                                    <HeaderStyle CssClass="GVFixedHeader" />
                                    <Columns>
                                        <asp:BoundField HeaderText="Module Name" DataField="ModuleName" SortExpression="ModuleName">
                                            <HeaderStyle CssClass="DGR_HEADER" />
                                        </asp:BoundField>
                                        <asp:BoundField HeaderText="Page Name" DataField="MenuName" SortExpression="MenuName">
                                            <HeaderStyle CssClass="DGR_HEADER" />
                                        </asp:BoundField>
                                        <asp:TemplateField HeaderText="Read">
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkFormRead"  runat="server"></asp:CheckBox>
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Center" />
                                            <HeaderStyle CssClass="DGR_HEADER" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Write">
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkFormWrite" runat="server"></asp:CheckBox>
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Center" />
                                            <HeaderStyle CssClass="DGR_HEADER" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Edit">
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkFormEdit" runat="server"></asp:CheckBox>
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Center" />
                                            <HeaderStyle CssClass="DGR_HEADER" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Delete">
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkFormDelete" runat="server"></asp:CheckBox>
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Center" />
                                            <HeaderStyle CssClass="DGR_HEADER" />
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="MenuCode" HeaderText="MenuCode">
                                            <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                            <ItemStyle CssClass="hiddencol"></ItemStyle>
                                        </asp:BoundField>
                                        <asp:BoundField DataField="GroupId" HeaderText="GroupId">
                                            <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                            <ItemStyle CssClass="hiddencol"></ItemStyle>
                                        </asp:BoundField>
                                        <asp:BoundField DataField="PageRightId" HeaderText="PageRightId">
                                            <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                            <ItemStyle CssClass="hiddencol"></ItemStyle>
                                        </asp:BoundField>
                                    </Columns>
                                    <RowStyle CssClass="DGR_ITEM" />
                                    <HeaderStyle CssClass="GVFixedHeader" />
                                    <AlternatingRowStyle CssClass="DGR_ALTERNATE" />
                                    <PagerStyle CssClass="DGR_PAGER"></PagerStyle>
                                    <PagerSettings Position="TopAndBottom" />
                                </asp:GridView>
                            </asp:Panel>
                        </td>
                    </tr>
                    <tr>
                        <td class="tableInnerTr" valign="top" align="center" colspan="2">
                            <asp:Button ID="BtnSaveAs" runat="server" CssClass="submit " Width="80px" Height="25px"
                                Text="Save As" BorderWidth="0px" OnClick="btnSaveAs_Click"></asp:Button>&nbsp;
                            <asp:Button ID="BtnSubmit" runat="server" CssClass="submit" Height="25px" Text="Save"
                                Width="80px" OnClick="BtnSubmit_Click" BorderWidth="0px" />&nbsp;
                            <asp:Button ID="BtnReset" runat="server" BorderWidth="0px" CssClass="submit" Height="25px"
                                Text="Clear" Width="80px" OnClick="BtnReset_Click" />
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
    </form>
</body>
</html>
