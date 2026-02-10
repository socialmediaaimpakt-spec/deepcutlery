<%@ page language="C#" autoeventwireup="true" inherits="Admin_Management_MemberManage, App_Web_membermanage.aspx.ae4f2567" enableEventValidation="false" viewStateEncryptionMode="Never" %>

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
		function validate()
			{
			    var doc = document.forms[0];
			    if(document.getElementById("trLogin") != null )
			    {
			          if (Trim(document.getElementById("txtLoginId").value) == "") 
				    {   
					    alert("Please Enter Login Id...");
					    document.getElementById("txtLoginId").focus();
					    return false;
				    }
				}
				if(document.getElementById("trpaswd")!=null)
			    {
		             if (Trim(document.getElementById("txtPassword").value) == "") 
		        {   
			        alert("Please Enter Password...");
			        document.getElementById("txtPassword").focus();
			        return false;
		        }
				}
			    if (Trim(document.getElementById("txtName").value) == "") 
				{   
					 alert("Please Enter " + document.getElementById("Label3").outerText + "...");
					document.getElementById("txtName").focus();
					return false;
				}
//				if(document.getElementById("trAddress")!=null)
//			    {
//				     if (Trim(document.getElementById("txtAddress").value) == "") 
//				    {   
//					    alert("Please Enter " + document.getElementById("Label6").outerText + "...");
//					    document.getElementById("txtAddress").focus();
//					    return false;
//				    }
//				}
				 if (document.getElementById("txtAddress").value.length > 255) 
				{   
					alert(document.getElementById("Label6").outerText + " can not be greater then 255 character...");
					document.getElementById("txtAddress").focus();
					return false;
				}
				if(document.getElementById("trCountry")!=null)
			    {
				    if (document.getElementById("cmbCountry").selectedIndex == 0) 
				    {
				        alert("Please Select Country Name ...");
					    document.forms[0].cmbCountry.focus()
					    return false;
				    }
				}
				if(document.getElementById("trState")!=null)
			    {
				     if (document.getElementById("cmbState").selectedIndex == 0) 
				    {
				        alert("Please Select State Name ...");
					    document.forms[0].cmbState.focus()
					    return false;
				    }
				}
				if(document.getElementById("trCity")!=null)
			    {
				   if (document.getElementById("cmbCity").selectedIndex == 0) 
				    {
				        alert("Please Select City Name ...");
					    document.forms[0].cmbCity.focus()
					    return false;
				    }
				}
				if(document.getElementById("trEmail")!=null )
				{
//			        if (Trim(doc.txtEmail.value)!="" )
//			        {
			            if (!validateEmail(Trim(doc.txtEmail.value),1,0)) 
                        {
                            alert('Invalid Email Address or was not entered');
                            document.forms[0].txtEmail.focus()
                            return false;
                        }
//                    }
	            }
//	            if (Trim(doc.txtDOB.value) == "") 
//				{   
//					alert("Please Select Date Of Birth  ...");
//					document.forms[0].imgCal.focus()
//					return false;
//				}
				
			    for(i=0;i<doc.HdnCount.value ;i++)
			    {
			       var ObjAddOn = document.getElementById("ObjAddOn_" + i.toString());
			       if (ObjAddOn.getAttribute("Validation")=='Y')
			       {
			        if(ObjAddOn.getAttribute("DataType")=='TT' || ObjAddOn.getAttribute("DataType")=='TN')
			        {
			            if(ObjAddOn.value=="")
			            {
			                alert("Please Enter " + ObjAddOn.getAttribute("Label") + "...");
			                ObjAddOn.focus();
			                return false;
			            }
			            if(IsNumber(ObjAddOn.value)==false && ObjAddOn.getAttribute("DataType")=='TN')
			            {
			                 alert("Please Enter Numeric Value For " + ObjAddOn.getAttribute("Label") + "...");
			                 ObjAddOn.focus();
			                 return false;
			            }
			         }
			         if(ObjAddOn.getAttribute("DataType")=='TD')
		                {
			                if(ObjAddOn.selectedIndex == 0)
			                {
			                    alert("Please Select " + ObjAddOn.getAttribute("Label") + "...");
			                    ObjAddOn.focus();
			                    return false;
			                }
		                }
			         }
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
     	function ClearDate()
		{
		    document.getElementById("txtDOB").value="";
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
                                    <font size="2"><b>Manage
                                        <%=Session["SearchName"]%>
                                    </b></font><font size="1">(Field Marks with * are required)</font>
                                </th>
                            </tr>
                            <tr id="trLogin" runat="server">
                                <td align="right" class="tableInnerTr" width="20%">
                                    <asp:Label ID="Label1" Text="Login Id:*" runat="server"></asp:Label>
                                    &nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtLoginId" runat="server" MaxLength="50" Width="255px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr runat="server" id="trpaswd">
                                <td align="right" class="tableInnerTr" width="20%">
                                    <asp:Label ID="Label2" Text="Password:*" runat="server"></asp:Label>
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtPassword" runat="server" CssClass="grey" MaxLength="50" TextMode="Password" Width="200px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" class="tableInnerTr" width="20%">
                                    <asp:Label ID="Label3" Text="Name*" runat="server"></asp:Label>&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <table class="tablebg" id="tbl2" runat="server" width="100%" border="0" align="right" valign="top" cellpadding="0" cellspacing="0">
                                        <tr valign="top">
                                            <td align="left" valign="top" class="tableInnerTr">
                                                <asp:TextBox ID="txtName" runat="server" MaxLength="50" Width="255px"></asp:TextBox>
                                            </td>
                                            <td align="left" valign="middle" class="tableInnerTr" width="20%">
                                                <asp:Label ID="lblCode" runat="server"></asp:Label>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr runat="server" id="trCompany">
                                <td align="right" class="tableInnerTr" width="20%">
                                    <asp:Label ID="Label4" Text="Company Name" runat="server"></asp:Label>&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtCompanyNm" runat="server" MaxLength="50" Width="255px"></asp:TextBox>
                                </td>
                            </tr>
                            <asp:Panel ID="pnlGender" runat="server">
                                <tr>
                                    <td align="right" class="tableInnerTr" width="20%">
                                        <asp:Label ID="Label5" runat="server"></asp:Label>&nbsp;
                                    </td>
                                    <td class="tableInnerTr" width="80%">
                                        <asp:RadioButton ID="RdMale" runat="server" BorderWidth="0" Checked="true" CssClass="black" GroupName="Gender" Text=" Male " />
                                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                        <asp:RadioButton ID="RdFemale" runat="server" BorderWidth="0" CssClass="black" GroupName="Gender" Text=" Female" />
                                    </td>
                                </tr>
                            </asp:Panel>
                            <tr runat="server" id="trAddress">
                                <td align="right" class="tableInnerTr" valign="top">
                                    <asp:Label ID="Label6" Text="Address" runat="server"></asp:Label>&nbsp;
                                </td>
                                <td class="tableInnerTr">
                                    <asp:TextBox ID="txtAddress" runat="server" MaxLength="255" Rows="3" TextMode="MultiLine" Width="355px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr runat="server" id="trCountry">
                                <td align="right" class="tableInnerTr" width="20%">
                                    <asp:Label ID="Label7" Text="Country*" runat="server"></asp:Label>&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:DropDownList ID="cmbCountry" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbCountry_SelectedIndexChanged">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr runat="server" id="trState">
                                <td align="right" class="tableInnerTr" width="20%">
                                    <asp:Label ID="Label8" Text="State*" runat="server"></asp:Label>&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:DropDownList ID="cmbState" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbState_SelectedIndexChanged">
                                        <asp:ListItem Value="0">Select State</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr runat="server" id="trCity">
                                <td align="right" class="tableInnerTr" width="20%">
                                    <asp:Label ID="Label9" Text="City*" runat="server"></asp:Label>&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:DropDownList ID="cmbCity" runat="server">
                                        <asp:ListItem Value="0">Select City</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr runat="server" id="trPincode">
                                <td align="right" class="tableInnerTr" width="20%">
                                    <asp:Label ID="Label10" Text="PinCode" runat="server"></asp:Label>&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtPinCode" runat="server" MaxLength="6" Width="100px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr runat="server" id="trTel">
                                <td align="right" class="tableInnerTr" width="20%">
                                    <asp:Label ID="Label11" Text="Telephone No" runat="server"></asp:Label>&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtTelNo" runat="server" CssClass="grey" MaxLength="100" Width="255px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr runat="server" id="trMobile">
                                <td align="right" class="tableInnerTr" width="20%">
                                    <asp:Label ID="Label12" Text="Mobile No" runat="server"></asp:Label>&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtMobile" runat="server" CssClass="grey" MaxLength="100" Width="255px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr runat="server" id="trFax">
                                <td align="right" class="tableInnerTr" width="20%">
                                    <asp:Label ID="Label13" Text="Fax No" runat="server"></asp:Label>&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtfax" runat="server" CssClass="grey" MaxLength="100" Width="255px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr runat="server" id="trEmail">
                                <td align="right" class="tableInnerTr" width="20%">
                                    <asp:Label ID="Label14" Text="E-Mail*" runat="server"></asp:Label>&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtEmail" runat="server" CssClass="grey" MaxLength="100" Width="255px"></asp:TextBox>
                                </td>
                            </tr>
                              <tr runat="server" id="trWebsite">
                                <td align="right" class="tableInnerTr" width="20%">
                                    <asp:Label ID="Label17" Text="Website" runat="server"></asp:Label>&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtWebsite" runat="server" CssClass="grey" MaxLength="100" Width="255px"></asp:TextBox>
                                </td>
                            </tr>
                            <asp:Panel ID="pnlDOB" runat="server">
                                <tr>
                                    <td align="right" class="tableInnerTr" width="20%">
                                        <asp:Label ID="Label15" Text="DOB" runat="server"></asp:Label>&nbsp;
                                    </td>
                                    <td class="tableInnerTr" width="80%">
                                        <asp:TextBox ID="txtDOB" runat="server" MaxLength="25" ReadOnly="true" Width="100px"></asp:TextBox>
                                        &nbsp;<img id="imgCal" runat="server" align="middle" alt="Click to Show Calendar" src="../Images/cal.gif" style="cursor: pointer;" />
                                        <asp:CalendarExtender ID="cal" runat="server" CssClass="zcCalendar" Format="dd-MMM-yyyy" PopupButtonID="imgCal" TargetControlID="txtDOB">
                                        </asp:CalendarExtender>
                                        &nbsp;<img align="absMiddle" alt="Click For Clear Date" border="0" class="ShowHand" onclick="ClearDate();" src="../Images/Clear-Data.gif" />
                                    </td>
                                </tr>
                            </asp:Panel>
                            <asp:Panel ID="pnlControl" runat="server">
                            </asp:Panel>
                            <tr>
                                <td align="right" class="tableInnerTr" width="20%">
                                    <asp:Label ID="Label16" Text="Status" runat="server"></asp:Label>&nbsp;
                                </td>
                                <td align="left" class="tableInnerTr" valign="top">
                                    <asp:CheckBox ID="chkStatus" runat="server" AutoPostBack="true" Checked="true" CssClass="chkTxt" OnCheckedChanged="chkStatus_CheckedChanged" Text=" Active" />
                                </td>
                            </tr>
                            <tr>
                                <td align="center" class="tableInnerTr" colspan="2">
                                    <asp:Button ID="BtnSaveAs" runat="server" BorderWidth="0px" CssClass="submit " Height="25px" OnClick="BtnSaveAs_Click" Text="Save As" Width="80px" />
                                    &nbsp;
                                    <asp:Button ID="BtnSubmit" runat="server" BorderWidth="0px" CssClass="submit" Height="25px" OnClick="BtnSubmit_Click" Text="Save" Width="80px" />
                                    &nbsp;
                                    <asp:Button ID="BtnReset" runat="server" BorderWidth="0px" CssClass="submit" Height="25px" OnClick="BtnReset_Click" Text="Reset" Width="80px" />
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
    <asp:HiddenField ID="HdnCount" runat="server" Value="0" />
    <asp:HiddenField ID="HdnAddOnDetailsId" runat="server" Value="0" />
    </form>
</body>
</html>
