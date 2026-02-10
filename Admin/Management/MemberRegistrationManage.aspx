<%@ page language="C#" autoeventwireup="true" inherits="Admin_Management_MemberRegistrationManage, App_Web_memberregistrationmanage.aspx.ae4f2567" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>
    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">
    <link href="../Include/zcCalendar.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript" src="../Include/js_functions.js"></script>

    <script language="javascript" type="text/javascript" src="../Include/email.js"></script>

    <script language="javascript" type="text/javascript">
        function Check()
			{
			    var doc = document.forms[0];
			   if (document.getElementById("cmbRegistrationType").selectedIndex == 0) 
				{   
					alert("Please Select Registration Type...");
					document.getElementById("cmbRegistrationType").focus();
					return false;
				}
		    }
		function validate()
			{
			    var doc = document.forms[0];
			    if (document.getElementById("cmbMember").selectedIndex == 0) 
				{   
					alert("Please Select Member Name...");
					document.getElementById("cmbMember").focus();
					return false;
				}
				 if (document.getElementById("cmbRegistrationType").selectedIndex == 0) 
				{   
					alert("Please Select Registration Type...");
					document.getElementById("cmbRegistrationType").focus();
					return false;
				}
				 if (document.getElementById("cmbPlanName").selectedIndex == 0) 
				{   
					alert("Please Select Plan Name ...");
					document.getElementById("cmbPlanName").focus();
					return false;
				}
				if (Trim(document.getElementById("txtRegistrationDeposit").value) == "") 
				{   
					alert("Please Enter Registration Deposit  ...");
					document.getElementById("txtRegistrationDeposit").focus();
					return false;
				}
				if (Trim(document.getElementById("txtRegisterationFees").value) == "") 
				{   
					alert("Please Enter Registration Fees  ...");
					document.getElementById("txtRegisterationFees").focus();
					return false;
				}
				if (document.getElementById("cmbPaymentMode").selectedIndex == 0) 
				{   
					alert("Please Select Payment Mode...");
					document.getElementById("cmbPaymentMode").focus();
					return false;
				}
				return true;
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
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0">
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server" EnablePartialRendering="true">
    </asp:ToolkitScriptManager>
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <table id="tblMain" cellspacing="0" cellpadding="0" width="99%" align="center">
                <tr>
                    <td valign="top" align="center">
                        <table width="100%" class="tablebg" cellspacing="1" cellpadding="1">
                            <tr>
                                <th colspan="2" align="left">
                                    <font size="2"><b>Manage Member Registration </b></font><font size="1">(Field Marks
                                        with * are required)</font>
                                </th>
                            </tr>
                            <tr>
                                <td align="right" class="tableInnerTr" width="20%">
                                    Registration Date*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <table id="" width="100%" cellspacing="0" cellpadding="1" class="tablebg">
                                        <tr class="tableInnerTr">
                                            <td>
                                                <asp:TextBox ID="txtRegistrationDate" runat="server" MaxLength="25" ReadOnly="true"
                                                    Width="100px"></asp:TextBox>
                                                &nbsp;<img id="imgCal" runat="server" align="middle" alt="Click to Show Calendar"
                                                    src="../Images/cal.gif" style="cursor: pointer;" />
                                                <asp:CalendarExtender ID="cal" runat="server" CssClass="zcCalendar" Format="dd-MMM-yyyy"
                                                    PopupButtonID="imgCal" TargetControlID="txtRegistrationDate">
                                                </asp:CalendarExtender>
                                            </td>
                                            <td align="right">
                                                Registration No.&nbsp;
                                            </td>
                                            <td width="30%" align="left">
                                                <b>
                                                    <asp:Label ID="lblNo" runat="server"></asp:Label></b>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" class="tableInnerTr" width="20%">
                                    Member Name*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:DropDownList ID="cmbMember" runat="server">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" class="tableInnerTr" width="20%">
                                    Registration Type*&nbsp;
                                </td>
                                <td align="left" class="tableInnerTr" valign="top">
                                    <asp:DropDownList ID="cmbRegistrationType" runat="server" AutoPostBack="true"
                                        onselectedindexchanged="cmbRegistrationType_SelectedIndexChanged">
                                        <asp:ListItem Value="">Select Registration Type</asp:ListItem>
                                        <asp:ListItem Value="A">Registration</asp:ListItem>
                                        <asp:ListItem Value="R">Renewal</asp:ListItem>
                                        <asp:ListItem Value="U">Upgradation</asp:ListItem>
                                        <asp:ListItem Value="C">Close</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" class="tableInnerTr" width="20%">
                                    Start Date*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <table id="Table1" width="100%" cellspacing="0" cellpadding="1" class="tablebg">
                                        <tr class="tableInnerTr">
                                            <td width="150px">
                                                <asp:TextBox ID="txtStartDate" runat="server" MaxLength="25" ReadOnly="true" Width="100px"
                                                    OnTextChanged="txtStartDate_TextChanged"></asp:TextBox>
                                                &nbsp;<img id="img1" runat="server" align="middle" alt="Click to Show Calendar" src="../Images/cal.gif"
                                                    style="cursor: pointer;" />
                                                <asp:CalendarExtender ID="CalendarExtender1" runat="server" CssClass="zcCalendar"
                                                    Format="dd-MMM-yyyy" PopupButtonID="img1" TargetControlID="txtStartDate" OnClientDateSelectionChanged="">
                                                </asp:CalendarExtender>
                                            </td>
                                            <td width="60px" align="right">
                                                Duration&nbsp;
                                            </td>
                                            <td width="100px" align="left">
                                                <asp:DropDownList ID="cmbDuration" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbDuration_SelectedIndexChanged">
                                                    <asp:ListItem Value="1">1</asp:ListItem>
                                                    <asp:ListItem Value="2">2</asp:ListItem>
                                                    <asp:ListItem Value="3">3</asp:ListItem>
                                                    <asp:ListItem Value="4">4</asp:ListItem>
                                                    <asp:ListItem Value="5">5</asp:ListItem>
                                                    <asp:ListItem Value="6">6</asp:ListItem>
                                                    <asp:ListItem Value="7">7</asp:ListItem>
                                                    <asp:ListItem Value="8">8</asp:ListItem>
                                                    <asp:ListItem Value="9">9</asp:ListItem>
                                                    <asp:ListItem Value="10">10</asp:ListItem>
                                                    <asp:ListItem Value="11">11</asp:ListItem>
                                                    <asp:ListItem Value="12">12</asp:ListItem>
                                                    <asp:ListItem Value="13">13</asp:ListItem>
                                                    <asp:ListItem Value="14">14</asp:ListItem>
                                                    <asp:ListItem Value="15">15</asp:ListItem>
                                                    <asp:ListItem Value="16">16</asp:ListItem>
                                                    <asp:ListItem Value="17">17</asp:ListItem>
                                                    <asp:ListItem Value="18">18</asp:ListItem>
                                                    <asp:ListItem Value="19">19</asp:ListItem>
                                                    <asp:ListItem Value="20">20</asp:ListItem>
                                                    <asp:ListItem Value="21">21</asp:ListItem>
                                                    <asp:ListItem Value="22">22</asp:ListItem>
                                                    <asp:ListItem Value="23">23</asp:ListItem>
                                                    <asp:ListItem Value="24">24</asp:ListItem>
                                                </asp:DropDownList>
                                            </td>
                                            <td width="60px" align="right">
                                                End Date&nbsp;
                                            </td>
                                            <td>
                                                <b>
                                                    <asp:Label ID="lblEndDate" runat="server"></asp:Label></b>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" class="tableInnerTr" width="20%">
                                    Plan Name*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:DropDownList ID="cmbPlanName" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbPlanName_SelectedIndexChanged">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    Registration Deposit (INR)*&nbsp;
                                </td>
                                <td valign="top">
                                    <asp:TextBox ID="txtRegistrationDeposit" runat="server" MaxLength="8" Width="110px"
                                        CssClass="numInput"></asp:TextBox>&nbsp;
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    Registeration Fees (INR)*&nbsp;
                                </td>
                                <td valign="top">
                                    <asp:TextBox ID="txtRegisterationFees" runat="server" MaxLength="8" Width="110px"
                                        CssClass="numInput"></asp:TextBox>&nbsp;
                                </td>
                            </tr>
                            <tr>
                                <td align="right" class="tableInnerTr" width="20%">
                                    Payment Mode*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:DropDownList ID="cmbPaymentMode" runat="server">
                                        <asp:ListItem Value="">Select Payment Mode</asp:ListItem>
                                        <asp:ListItem Value="C">Cash</asp:ListItem>
                                        <asp:ListItem Value="CQ">Cheque</asp:ListItem>
                                        <asp:ListItem Value="CC">Credit Card</asp:ListItem>
                                        <asp:ListItem Value="DD">Demand Draft</asp:ListItem>
                                        <asp:ListItem Value="BT">Bank Transfer</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" class="tableInnerTr" width="20%" valign="top">
                                    Comments&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtComments" runat="server" TextMode="MultiLine" Width="90%" Rows="3">
                                    </asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td align="center" class="tableInnerTr" colspan="2">
                                    <asp:Button ID="BtnSaveAs" runat="server" BorderWidth="0px" CssClass="submit " Height="25px"
                                        OnClick="BtnSaveAs_Click" Text="Save As" Width="80px" />
                                    &nbsp;
                                    <asp:Button ID="BtnSubmit" runat="server" BorderWidth="0px" CssClass="submit" Height="25px"
                                        OnClick="BtnSubmit_Click" Text="Save" Width="80px" />
                                    &nbsp;
                                    <asp:Button ID="BtnReset" runat="server" BorderWidth="0px" CssClass="submit" Height="25px"
                                        OnClick="BtnReset_Click" Text="Reset" Width="80px" />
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
    </form>
</body>
</html>
