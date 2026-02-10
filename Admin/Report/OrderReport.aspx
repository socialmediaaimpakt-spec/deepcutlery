<%@ page language="C#" autoeventwireup="true" inherits="Admin_Report_OrderReport, App_Web_orderreport.aspx.4ee61fc1" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">
    <link href="../Include/zcCalendar.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript">
        function validate() 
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
				
				if (doc.cmbOrderType.selectedIndex == 0)
		        {
			        alert("Please Select Order Type...");
			        doc.cmbOrderType.focus()
			        return false;
		        }
				else
				{
				    return true;
				}
			}
    </script>

</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0">
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager runat="Server" EnablePartialRendering="true" ID="ScriptManager1" />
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
                            From Date&nbsp;
                        </td>
                        <td width="30%" valign="top">
                            <asp:TextBox ID="txtFromDate" runat="server" MaxLength="25" Width="100px" ReadOnly="true"></asp:TextBox>
                            <img id="imgCal1" style="cursor: pointer;" runat="server" alt="Click to Show Calendar"
                                align="middle" src="../Images/cal.gif" />
                            <asp:CalendarExtender ID="cal1" runat="server" PopupButtonID="imgCal1" TargetControlID="txtFromDate"
                                Format="dd-MMM-yyyy" CssClass="zcCalendar">
                            </asp:CalendarExtender>
                        </td>
                        <td width="10%" align="right">
                            To Date&nbsp;
                        </td>
                        <td width="40%" valign="top">
                            <asp:TextBox ID="txtToDate" runat="server" MaxLength="25" Width="100px" ReadOnly="true"></asp:TextBox>
                            <img id="imgCal2" style="cursor: pointer;" runat="server" alt="Click to Show Calendar"
                                align="middle" src="../Images/cal.gif" />
                            <asp:CalendarExtender ID="cal2" runat="server" PopupButtonID="imgCal2" TargetControlID="txtToDate"
                                Format="dd-MMM-yyyy" CssClass="zcCalendar">
                            </asp:CalendarExtender>
                        </td>
                    </tr>
                    <tr class="tableInnerTr">
                        <td width="20%" align="right">
                            Filter&nbsp;
                        </td>
                        <td colspan="3">
                            <asp:DropDownList ID="cmbSearch" runat="server">
                                <asp:ListItem Value="0">Search Option</asp:ListItem>
                                <asp:ListItem Value="MemberName">Member Name</asp:ListItem>
                            </asp:DropDownList>
                            &nbsp;&nbsp;
                            <asp:TextBox ID="txtSearch" runat="server" MaxLength="50" Width="204px"></asp:TextBox>
                        </td>
                    </tr>
                    <tr class="tableInnerTr" >
                        <td width="20%" align="right">
                            Order Type&nbsp;
                        </td>
                        <td colspan="3">
                            <asp:DropDownList ID="cmbOrderType" runat="server">
                                <asp:ListItem Value="">Select Order Type</asp:ListItem>
                                <asp:ListItem Value="P">Pending</asp:ListItem>
                                <asp:ListItem Value="CO">Confirm</asp:ListItem>
                                <asp:ListItem Value="R">Reject</asp:ListItem>
                                <asp:ListItem Value="C">Cancel</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr class="tableInnerTr">
                        <td width="20%" align="right">
                            &nbsp;
                        </td>
                        <td colspan="3">
                            <asp:RadioButton ID="Rdhtml" runat="server" Text=" PRINT IN HTML " GroupName="Sort"
                                Checked="true"></asp:RadioButton>
                            &nbsp;&nbsp;<asp:RadioButton ID="Rdxls" runat="server" Text=" PRINT IN EXCEL" GroupName="Sort">
                            </asp:RadioButton>
                        </td>
                    </tr>
                    <tr class="tableInnerTr">
                        <td align="center" colspan="4">
                            <asp:Button ID="BtnPrint" runat="server" CssClass="submit" Height="25px" Width="80px"
                                Text="Print" BorderWidth="0px" OnClick="BtnPrint_Click"></asp:Button>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
    </form>
</body>
</html>
