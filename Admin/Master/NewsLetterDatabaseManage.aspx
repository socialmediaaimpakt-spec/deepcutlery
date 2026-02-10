<%@ page language="C#" autoeventwireup="true" inherits="NewsLetterDatabaseManage, App_Web_newsletterdatabasemanage.aspx.34b57aca" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit.HTMLEditor"
    TagPrefix="HTMLEditor" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript">
       
        function check(str)
            {
                    var at="@";
		            var dot=".";
		            var lat=str.indexOf(at);
		            var lstr=str.length;
		            var ldot=str.indexOf(dot);
		        if (str.indexOf(at)==-1)
		        {
		            alert("Invalid E-mail ID");
		            return false;
		        }
	            else if (str.indexOf(at)==-1 || str.indexOf(at)==0 || str.indexOf(at)==lstr)
		        {
		            alert("Invalid E-mail ID");
		            return false;
		        }
	            if (str.indexOf(dot)==-1 || str.indexOf(dot)==0 || str.indexOf(dot)==lstr)
		        {
		            alert("Invalid E-mail ID");
		            return false;
		        }
		        if (str.indexOf(at,(lat+1))!=-1)
		        {
		            alert("Invalid E-mail ID");
		            return false;
		        }
	            if (str.substring(lat-1,lat)==dot || str.substring(lat+1,lat+2)==dot)
		        {
		            alert("Invalid E-mail ID");
		            return false;
		        }
		        if (str.indexOf(dot,(lat+2))==-1)
		        {
		            alert("Invalid E-mail ID");
		            return false;
		        }		
		        if (str.indexOf(" ")!=-1)
		        {
		            alert("Invalid E-mail ID");
		            return false;
		        }      
 	        return true;
 	     }
       
        function validate() 
	    {
	        var doc = document.forms[0];
	        var emailID=document.forms[0].txtEmail;
			
			if (doc.cmbNCategory.selectedIndex == 0) 
			{
			    alert("Please Select News Letter Category...");
			    document.forms[0].cmbNCategory.focus();
			    return false;
			}
			else if ((emailID.value==null)||(emailID.value==""))
	         {
		            alert("Please Enter Email ID");
		            emailID.focus()
		            return false;
	         }
	        else if (check(emailID.value)==false)
	         {
		    		emailID.focus()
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
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('cmbNCategory').focus();">
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
    </asp:ToolkitScriptManager>
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Always">
        <ContentTemplate>
            <table id="tblMain" cellspacing="0" cellpadding="0" width="99%" align="center">
                <tr>
                    <td valign="top" align="center">
                        <table class="tablebg" id="tblProduct" cellspacing="1" cellpadding="1" width="99%"
                            align="center" border="0">
                            <tr>
                                <td class="tablebg" colspan="2">
                                    <b>News Letter Database Details</b>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    <b>News Letter Category*</b>&nbsp;
                                </td>
                                <td valign="top" align="left">
                                    &nbsp;<asp:DropDownList ID="cmbNCategory" runat="server">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                           
                            <tr class="tableInnerTr">
                                <td valign="middle" align="right">
                                    <b>Email Address*</b>&nbsp;
                                </td>
                                <td valign="top">
                                    &nbsp;<asp:TextBox ID="txtEmail" runat="server" MaxLength="150" Width="251px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                   <b> Email Address Status </b>&nbsp;
                                </td>
                                <td align="left" valign="top" class="tableInnerTr">
                                    <asp:CheckBox ID="chkStatus" runat="server" Text=" Active" Checked="true" CssClass="chkTxt"
                                        AutoPostBack="true" OnCheckedChanged="chkStatus_CheckedChanged" />
                                </td>
                            </tr>
                        </table>
                        <br />
                        <table class="tablebg" id="tbldelete" cellspacing="1" cellpadding="1" width="100%"
                            border="0">
                            <tr>
                                <td class="tableInnerTr" align="center">
                                    <asp:Button ID="BtnSaveAs" runat="server" BorderWidth="0px" CssClass="submit " 
                                        Height="25px" OnClick="BtnSaveAs_Click" Text="Save As" Width="80px" />
                                    &nbsp;<asp:Button ID="BtnSubmit" runat="server" BorderWidth="0px" CssClass="submit" Height="26px"
                                        Text="Save" Width="80px" OnClick="BtnSubmit_Click" />&nbsp;
                                    <asp:Button ID="BtnReset" runat="server" BorderWidth="0px" CssClass="submit" Height="25px"
                                        OnClick="BtnReset_Click" Text="Reset" Width="80px" />
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </ContentTemplate>
    </asp:UpdatePanel>
    </form>
</body>
</html>
