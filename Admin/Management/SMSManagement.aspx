<%@ page language="C#" autoeventwireup="true" inherits="Admin_Management_SMSManagement, App_Web_smsmanagement.aspx.ae4f2567" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet"/>
    <link href="../Include/zcCalendar.css" type="text/css" rel="stylesheet"/>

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
     	    function OpenPopup(id)
     	    {
     	        alert(id);
     	    }
    
    function MemberDetails(MID)
      {
            var url;
            url = "MemberDetails.aspx?MID=" + MID
            window.open(url,'win','height=400,width=700,resizable=no,scrollbars=yes,status=yes,top=10,left=10');
       }
    
			 			function CheckSMSSelectionText(spanChk)
			{
				var doc = document.forms[0];	
				var theBox=spanChk;
				var elm=theBox.form.elements;
				strIf = "NO";
				for(i=0;i<elm.length;i++)
				{
					if(elm[i].type=="checkbox" && elm[i].id!="chkAll")
					{
						if(elm[i].checked==true)
						{
							strIf = "YES";
						}
					}
				} 

				if(Trim(strIf) == "NO")
				{
					alert("Select Atleast One Mobile Number To Send SMS ! ");
					return false;
				}	
				if (Trim(doc.txtSMS.value) == "") 
				    {
					    alert("Please Enter The Message...");
					    document.forms[0].txtSMS.focus()
					    return false;
				    }
				else
				{
					if (confirm("Are You Sure Want To Send SMS ? "))
					{
						return(true);
					}
					else
					{
						return(false);
					}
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
                            Filter&nbsp;
                        </td>
                        <td colspan="3">
                            <asp:DropDownList ID="cmbSearch" runat="server">
                                <asp:ListItem Value="0">Search Option</asp:ListItem>
                            </asp:DropDownList>
                            &nbsp;&nbsp;
                            <asp:TextBox ID="txtSearch" runat="server" MaxLength="50" Width="204px"></asp:TextBox>
                        </td>
                    </tr>
                  
                        <tr class="tableInnerTr">
                            <td width="20%" align="right">
                                Status&nbsp;
                            </td>
                            <td colspan="3">
                                <asp:DropDownList ID="cmbStatus" runat="server">
                                    <asp:ListItem Value="2">Both</asp:ListItem>
                                    <asp:ListItem Value="0">Active</asp:ListItem>
                                    <asp:ListItem Value="1">Not Active</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                        </tr>
            
                    <tr class="tableInnerTr">
                        <td width="20%" align="right">
                            No. Of Record Per Page&nbsp;
                        </td>
                        <td colspan="3">
                            <asp:TextBox ID="txtRecord" runat="server" CssClass="numinput" Width="40px" MaxLength="3">15</asp:TextBox>
                        </td>
                    </tr>
                    <tr class="tableInnerTr">
                        <td align="center" colspan="4">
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
                                        <font size="2"><b>
                                            <asp:Label ID="lblbday" runat="server" Text="Label"></asp:Label></b>&nbsp;<strong>[Records
                                                Found :
                                                <asp:Label ID="lblRecCount" runat="server" CssClass="MSGRecCount"></asp:Label>]</strong>
                                        </font>
                                      
                                    </td>
                                </tr>
                                <tr>
                                    <td class="tableInnerTr" align="center">
                                        <asp:GridView ID="GVMember" Width="100%" runat="server" CellPadding="0" CellSpacing="0"
                                            AllowSorting="true" AutoGenerateColumns="False" AlternatingRowStyle-CssClass="DGR_ALTERNATE"
                                            RowStyle-CssClass="DGR_ITEM" HeaderStyle-CssClass="DGR_HEADER" AllowPaging="True"
                                            HeaderStyle-Height="25px" OnPageIndexChanging="ChangePage" OnSorting="SortRecords"
                                           BorderColor="#E0E4EA">
                                            <Columns>
                                                <asp:TemplateField HeaderStyle-CssClass="DGR_HEADER" ItemStyle-Width="1%">
                                                    <HeaderTemplate>
                                                        <asp:CheckBox ID="chkAll" onclick="javascript:SelectGRIDCheckBox(this);" runat="server"
                                                            AutoPostBack="false" ToolTip="Select/Deselect All"></asp:CheckBox>
                                                    </HeaderTemplate>
                                                    <ItemTemplate>
                                                        <asp:CheckBox ID="chkFollowUpid" runat="server"></asp:CheckBox>
                                                    </ItemTemplate>
                                                    <ItemStyle HorizontalAlign="Center" />
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                </asp:TemplateField>
                                                <asp:BoundField DataField="MemberId" HeaderText="MemberId" ReadOnly="True" ItemStyle-Width="0%" >
                                                    <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                    <HeaderStyle CssClass="hiddencol" />
                                                </asp:BoundField>
                                               
                                                <asp:BoundField DataField="MemberName" HeaderText="Member Name" ReadOnly="True" ItemStyle-Width="25%" SortExpression="MemberName">
                                                </asp:BoundField>
                                                <asp:BoundField DataField="MemberLoginId" SortExpression="MemberLoginId" HeaderText="Login Id" ReadOnly="True" ItemStyle-Width="20%">
                                                </asp:BoundField>
                                                <asp:BoundField DataField="MobileNo" SortExpression="MobileNo" HeaderText="Mobile No." ReadOnly="True"
                                                    ItemStyle-Width="10%"></asp:BoundField>
                                                <asp:BoundField DataField="CityName" SortExpression="CityName" HeaderText="City" ReadOnly="True"
                                                    ItemStyle-Width="10%"></asp:BoundField>
                                                <asp:BoundField DataField="StateName" SortExpression="StateName" HeaderText="State" ReadOnly="True" ItemStyle-Width="10%" >
                                                </asp:BoundField>
                                                <asp:BoundField DataField="CountryName" SortExpression="CountryName"  HeaderText="Country" ReadOnly="True" ItemStyle-Width="10%">
                                                    <HeaderStyle />
                                                </asp:BoundField>
                                                <asp:BoundField DataField="MemberStatus" SortExpression="MemberStatus" HeaderText="Status" ReadOnly="True" ItemStyle-Width="10%">
                                                    <HeaderStyle />
                                                </asp:BoundField>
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
                            <table class="tablebg" id="tbldelete" cellspacing="0" cellpadding="1" width="99%"
                                border="0">
                                <tr>
                                    <td width="65%" valign="middle" class="tableInnerTr" align="center">
                                    
                                            <asp:TextBox ID="txtSMS" runat="server" Height="70px"  Width="280px"  TextMode="MultiLine"></asp:TextBox>
                                           (only 450 characters allowed)
                                    </td>
                                </tr>
                                <tr>
                                <td  width="65%" valign="middle" class="tableInnerTr" align="center">
                                            <asp:Button ID="BtnSms" runat="server" Text="Send SMS"
                                            Width="80px" Height="26px" CssClass="submit" onclick="BtnSms_Click" />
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
