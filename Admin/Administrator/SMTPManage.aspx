<%@ page language="C#" autoeventwireup="true" inherits="Admin_SMTPManage, App_Web_smtpmanage.aspx.ebdf8685" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit.HTMLEditor"
    TagPrefix="HTMLEditor" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>
    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script language="javascript" src="../Include/js_functions.js" type="text/javascript"> </script>

    <script language="javascript" type="text/javascript">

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
				if (doc.cmbSMTPTypeCode.selectedIndex == 0) 
				{
					alert("Please Select SMTP Type...");
					document.forms[0].cmbSMTPTypeCode.focus();
					return false;
				}
				else if (Trim(doc.txtSMTPAddress.value) == "") 
				{
					alert("Please Enter SMTP Address...");
					document.forms[0].txtSMTPAddress.focus();
					return false;
				}				
				else if (Trim(doc.txtSMTPUserName.value) == "")
			    {
			       	alert("Please Enter SMTP UserName...");
					document.forms[0].txtSMTPUserName.focus();
					return false;
			    }
			    else if (Trim(doc.txtSMTPPassword.value) == "")
			    {
			       	alert("Please Enter SMTP Password...");
					document.forms[0].txtSMTPPassword.focus();
					return false;
			    }
			    else if (Trim(doc.txtSMTPEmailAddress.value) == "")
			    {
			       	alert("Please Enter SMTP EmailAddress...");
					document.forms[0].txtSMTPEmailAddress.focus();
					return false;
			    }
			    else if (Trim(doc.txtEmailSubject.value) == "")
			    {
			       	alert("Please Enter Email Subject...");
					document.forms[0].txtEmailSubject.focus();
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
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <table id="tblMain" cellspacing="0" cellpadding="0" width="99%" align="center">
                <tr>
                    <td valign="top" align="center">
                        <table width="100%" class="tablebg" cellspacing="1" cellpadding="1">
                            <tr>
                                <th colspan="2" align="left">
                                    <font size="2"><b>Manage SMTP </b></font><font size="1">(Field Marks with * are required)</font>
                                </th>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    SMTP Type*
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <table class="tablebg" id="tbl3" runat="server" width="100%" border="0" valign="top"
                                        cellpadding="0" cellspacing="0">
                                        <tr valign="top" class="tableInnerTr">
                                            <td valign="top">
                                                <asp:DropDownList ID="cmbSMTPTypeCode" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbSMTPTypeCode_SelectedIndexChanged">
                                                </asp:DropDownList>
                                            </td>
                                            <td valign="top" width="150px" align="right">
                                                <asp:CheckBox ID="chkStatus" runat="server" Text=" Active" Checked="true" CssClass="chkTxt"
                                                    AutoPostBack="true" OnCheckedChanged="chkStatus_CheckedChanged" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    SMTP Address*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtSMTPAddress" runat="server" MaxLength="100" Width="200px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    SMTP UserName*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtSMTPUserName" runat="server" MaxLength="100" Width="200px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    SMTP Password*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtSMTPPassword" runat="server" MaxLength="100" Width="200px" TextMode="Password"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    SMTP EmailAddress*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtSMTPEmailAddress" runat="server" MaxLength="100" Width="200px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    SMTP CCEmailAddress&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtSMTPCCEmailAddress" runat="server" MaxLength="100" Width="200px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Email Subject*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtEmailSubject" runat="server" MaxLength="100" Width="200px"></asp:TextBox>
                                </td>
                            </tr>
                            <asp:Panel ID="pnlMember" runat="server" Visible="false">
                                <tr>
                                    <td class="tableInnerTr" width="20%" align="right">
                                        Attach Member Login Detail&nbsp;
                                    </td>
                                    <td align="left" valign="top" class="tableInnerTr">
                                        <asp:CheckBox ID="chkAttachMember" runat="server" Text=" Active" Checked="true" CssClass="chkTxt"
                                            AutoPostBack="true" OnCheckedChanged="chkAttachMember_CheckedChanged" />
                                    </td>
                                </tr>
                            </asp:Panel>
                            <tr class="tableInnerTr">
                                <td colspan="2">
                                    <asp:Panel ID="Panel2" runat="server" CssClass="collapsePanelHeader" Height="30px"
                                        Style="cursor: pointer;">
                                        <div style="padding: 5px; cursor: pointer; vertical-align: middle;">
                                            <div style="float: left; margin-left: 20px;">
                                                <asp:Label ID="Label1" runat="server">(Show Content Details...)</asp:Label>
                                            </div>
                                            <div style="float: right; vertical-align: middle;">
                                                <asp:ImageButton ID="Image1" runat="server" ImageUrl="../Images/expand_blue.jpg"
                                                    AlternateText="(Show Content Details...)" />
                                            </div>
                                        </div>
                                    </asp:Panel>
                                    <asp:Panel ID="Panel1" runat="server" CssClass="collapsePanel" Height="0">
                                        <br />
                                        <HTMLEditor:Editor runat="server" ID="txtContentDetails" Height="350px" AutoFocus="true"
                                            Width="100%" />
                                    </asp:Panel>
                                    <asp:CollapsiblePanelExtender ID="cpeContent" runat="Server" TargetControlID="Panel1"
                                        CollapsedSize="5" ExpandedSize="0" ExpandControlID="Panel2" CollapseControlID="Panel2"
                                        AutoCollapse="false" AutoExpand="false" TextLabelID="Label1" Collapsed="true"
                                        ImageControlID="Image1" SuppressPostBack="true" ExpandedText="(Hide Content Details...)"
                                        CollapsedText="(Show Content Details...)" ExpandedImage="../Images/collapse_blue.jpg"
                                        CollapsedImage="../Images/expand_blue.jpg">
                                    </asp:CollapsiblePanelExtender>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td colspan="2">
                                    <asp:Panel ID="Panel4" runat="server" CssClass="collapsePanelHeader" Height="30px"
                                        Style="cursor: pointer;">
                                        <div style="padding: 5px; cursor: pointer; vertical-align: middle;">
                                            <div style="float: left; margin-left: 20px;">
                                                <asp:Label ID="Label2" runat="server">(Show Signature Details...)</asp:Label>
                                            </div>
                                            <div style="float: right; vertical-align: middle;">
                                                <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="../Images/expand_blue.jpg"
                                                    AlternateText="(Show Signature Details...)" />
                                            </div>
                                        </div>
                                    </asp:Panel>
                                    <asp:Panel ID="Panel3" runat="server" CssClass="collapsePanel" Height="0">
                                        <br />
                                        <HTMLEditor:Editor runat="server" ID="txtSignatureDetails" Height="300px" AutoFocus="true"
                                            Width="100%" />
                                    </asp:Panel>
                                    <asp:CollapsiblePanelExtender ID="cpeSignature" runat="Server" TargetControlID="Panel3"
                                        CollapsedSize="5" ExpandedSize="0" ExpandControlID="Panel4" CollapseControlID="Panel4"
                                        AutoCollapse="false" AutoExpand="false" TextLabelID="Label2" Collapsed="true"
                                        ImageControlID="Image1" SuppressPostBack="true" ExpandedText="(Hide Signature Details...)"
                                        CollapsedText="(Show Signature Details...)" ExpandedImage="../Images/collapse_blue.jpg"
                                        CollapsedImage="../Images/expand_blue.jpg">
                                    </asp:CollapsiblePanelExtender>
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
