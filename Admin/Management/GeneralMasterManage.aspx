<%@ page language="C#" autoeventwireup="true" inherits="GeneralMasterManage, App_Web_generalmastermanage.aspx.ae4f2567" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>
    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">
    <link href="../Include/zcCalendar.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript" src="../Include/js_functions.js"></script>

    <script language="javascript" type="text/javascript" src="../Include/email.js"></script>

    <script language="javascript" type="text/javascript">
		function validate()
			{
			    var doc = document.forms[0];
			 	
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
                            <asp:Panel ID="pnlControl" runat="server">
                            </asp:Panel>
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
