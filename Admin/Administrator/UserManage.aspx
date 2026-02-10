<%@ page language="C#" autoeventwireup="true" inherits="Admin_UserManage, App_Web_usermanage.aspx.ebdf8685" enableEventValidation="false" viewStateEncryptionMode="Never" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>
    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <script language="javascript">

            function DisableValidators(flag)
            {
               for (i = 0; i < Page_Validators.length; i++) 
               { 
                Page_Validators[i].enabled = flag;              
               }
            }
            function EnableVal()
            {
                DisableValidators(true);
                Page_ClientValidate();   

                if(!Page_IsValid)
                {
                    DisableValidators(false);

                }
                return Page_IsValid;
            }
    		function validate() 
			{
				var doc = document.forms[0];
				if (Trim(doc.txtLoginName.value) == "") 
				{
					alert("Please Enter Login Name...");
					document.forms[0].txtLoginName.focus();
					return false;
				}
				else if (Trim(doc.txtLoginPassword.value) == "") 
				{
					alert("Please Enter Password...");
					document.forms[0].txtLoginPassword.focus();
					return false;
				}				
				else if (Trim(doc.txtUserName.value) == "")
			    {
			       	alert("Please Enter User Name...");
					document.forms[0].txtUserName.focus();
					return false;
			    }
				else if (doc.cmbGroup.selectedIndex == 0) 
				{
				    alert("Please Select Group...");
					document.forms[0].cmbGroup.focus();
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
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('txtLoginName').focus();">
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <table id="tblMain" cellspacing="0" cellpadding="0" width="99%" align="center">
                <tr>
                    <td valign="top" align="center">
                        <table width="100%" class="tablebg" cellspacing="1" cellpadding="1">
                            <tr>
                                <th colspan="2" align="left">
                                    <font size="2"><b>Manage User </b></font><font size="1">(Field Marks with * are required)</font>
                                </th>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Login Name*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtLoginName" runat="server" MaxLength="10" Width="120px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Login Password*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtLoginPassword" runat="server" MaxLength="10" Width="120px" TextMode="Password"
                                        Wrap="false"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    User Name*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtUserName" runat="server" MaxLength="100" Width="200px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Group Name*
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:DropDownList ID="cmbGroup" runat="server">
                                    </asp:DropDownList>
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
                                <td class="tableInnerTr" align="center" colspan="2">
                                    <asp:Button ID="BtnSaveAs" runat="server" CssClass="submit " Width="80px" Height="25px"
                                        Text="Save As" BorderWidth="0px" OnClick="BtnSaveAs_Click"></asp:Button>&nbsp;
                                    <asp:Button ID="BtnSubmit" runat="server" CssClass="submit" Height="25px" Width="80px"
                                        BorderWidth="0px" Text="Save" OnClick="BtnSubmit_Click"></asp:Button>&nbsp;
                                    <asp:Button ID="BtnReset" runat="server" CssClass="submit" Height="25px" Width="80px"
                                        BorderWidth="0px" Text="Reset" OnClick="BtnReset_Click"></asp:Button>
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
