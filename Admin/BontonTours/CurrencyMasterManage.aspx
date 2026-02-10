<%@ page language="C#" autoeventwireup="true" inherits="CurrencyMasterManage, App_Web_currencymastermanage.aspx.6c5a0da7" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript">
		function validate() 
		{
			var doc = document.forms[0];
			if (Trim(doc.txtCurrencyName.value) == "") 
			{
				alert("Please Enter Currency Name...");
				document.forms[0].txtCurrencyName.focus()
				return false;
			}
			else
			{
				return true;
			}
		 }	
		 function CheckCurrency(spanChk)
			{		
				var doc = document.forms[0];
				var patt = /(\d*)\.{1}(\d{0,2})/;
				var donepatt = /^(\d*)\.{1}(\d{2})$/;
				var str = spanChk.value;
				var result;
				if (!str.match(donepatt))
				{
					result = str.match(patt);
					if (result!= null)
					{
						spanChk.value = spanChk.value.replace(/[^\d]/gi,'');
						str = result[1] + '.' + result[2] ;
						spanChk.value = str;
					}
					else
					{
						if (spanChk.value.match(/[^\d]/gi))
						spanChk.value = spanChk.value.replace(/[^\d]/gi,'');
					}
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
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('txtConversion').focus();">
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
                                    <font size="2"><b>Manage Currency </b></font><font size="1">(Field Marks with * are
                                        required)</font>
                                </th>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Currency Name*&nbsp;
                                </td>
                                <td class="tableInnerTr" width="80%">
                                    <asp:TextBox ID="txtCurrencyName" runat="server" Width="255px" MaxLength="50"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" align="right">
                                    Currency Code&nbsp;
                                </td>
                                <td class="tableInnerTr">
                                    <asp:TextBox ID="txtCurrencyCode" MaxLength="5" runat="server"  CssClass="numInput" Width="80px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" align="right">
                                    Conversion&nbsp;
                                </td>
                                <td class="tableInnerTr">
                                    <asp:TextBox ID="txtConversion" runat="server" MaxLength="8" CssClass="numInput" Width="80px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="tableInnerTr" width="20%" align="right">
                                    Default&nbsp;
                                </td>
                                <td align="left" valign="top" class="tableInnerTr">
                                    <asp:CheckBox ID="chkDefault" runat="server" Text=" Yes" Checked="true" CssClass="chkTxt"
                                        AutoPostBack="true" OnCheckedChanged="chkDefault_CheckedChanged" />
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
    </form>
</body>
</html>
