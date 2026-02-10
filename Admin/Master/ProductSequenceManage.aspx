<%@ page language="C#" autoeventwireup="true" inherits="Master_ProductSequenceManage, App_Web_productsequencemanage.aspx.34b57aca" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit.HTMLEditor"
    TagPrefix="HTMLEditor" %>
<%--<%@ Register TagPrefix="FTB" Namespace="FreeTextBoxControls" Assembly="FreeTextBox" %>--%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml" lang="en" xml:lang="en">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>
    <script language="javascript" src="../Include/js_functions.js"> </script>
    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">
    <script language="javascript" type="text/javascript">
        function CheckSequenceValidation(Sq) 
	    {
	         var i;
	         i=0;
	         var doc = document.forms[0];
	         for(i=1;i<=6;i++)
			 {
			     if (Sq !=i)
			     {
    		         var Seq = document.getElementById("cmbSequence" + Sq );
    		         var Seq1 = document.getElementById("cmbSequence" + i );
    		         if (Seq1.selectedIndex > 0)
    		          {
    		             if  (Seq.value == Seq1.value)
			              {
        			         alert("Duplicate Sequence");
        			         Seq.selectedIndex = 0;
        			         Seq.focus();
        			         return false;
			              }
			          }
			      }
             }	    
	    }
       
        function validate() 
	    {
            var doc = document.forms[0];
            if (doc.cmbCategory.selectedIndex == 0) 
			{
			    alert("Please Select Category...");
			    document.forms[0].cmbCategory.focus();
			    return false;
			}
		    if (doc.cmbSequence1.selectedIndex == 0) 
			{
			    alert("Please Select Product Sequence 1...");
			    document.forms[0].cmbSequence1.focus();
			    return false;
			}
			
			if (doc.cmbSequence3.selectedIndex > 0) 
			{
			    if (doc.cmbSequence2.selectedIndex == 0)
			    {
			        alert("Please Select Product Sequence 2...");
			        document.forms[0].cmbSequence2.focus();
			        return false;
			    }
			}
			if (doc.cmbSequence4.selectedIndex > 0) 
			{
			    if (doc.cmbSequence3.selectedIndex == 0)
			    {
			        alert("Please Select Product Sequence 3...");
			        document.forms[0].cmbSequence3.focus();
			        return false;
			    }
			}
			if (doc.cmbSequence5.selectedIndex > 0) 
			{
			    if (doc.cmbSequence4.selectedIndex == 0)
			    {
			        alert("Please Select Product Sequence 4...");
			        document.forms[0].cmbSequence4.focus();
			        return false;
			    }
			}
			
			if (doc.cmbSequence6.selectedIndex > 0) 
			{
			    if (doc.cmbSequence5.selectedIndex == 0)
			    {
			        alert("Please Select Product Sequence 5...");
			        document.forms[0].cmbSequence5.focus();
			        return false;
			    }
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
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0" onload="document.all('cmbCategory').focus();">
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager runat="Server" EnablePartialRendering="true" ID="ScriptManager1" />
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Always">
        <ContentTemplate>
            <table class="tablebg" id="Table15" cellspacing="1" cellpadding="1" width="99%" align="center"
                border="0">
                <tr>
                    <td class="tablebg" colspan="2">
                        <b>Product Sequence</b>
                    </td>
                </tr>
                <tr class="tableInnerTr" align="right">
                    <td width="20%">
                        Category*&nbsp;
                    </td>
                    <td valign="top">
                        <table class="tablebg" id="tbl2" runat="server" width="100%" border="0" align="right"
                            valign="top" cellpadding="0" cellspacing="0">
                            <tr valign="top">
                                <td align="left" valign="top" class="tableInnerTr" colspan="2">
                                    <asp:DropDownList ID="cmbCategory" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbCategory_SelectedIndexChanged">
                                    </asp:DropDownList>
                                    &nbsp;<asp:ImageButton ID="ImgBtnCategory" runat="server" AlternateText="Click For Refresh"
                                        BorderWidth="0px" ImageUrl="../Images/refresh-icon.gif" OnClientClick="" OnClick="ImgBtnCategory_Click" />
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <asp:UpdateProgress runat="server" ID="UpdatePanelProgress" DynamicLayout="true">
                    <ProgressTemplate>
                        <img id="ImgWait" runat="Server" src="../Images/wait.gif" alt="" />
                        Please Wait...
                    </ProgressTemplate>
                </asp:UpdateProgress>
                <tr class="tableInnerTr">
                    <td width="20%" align="right">
                        Sub Category&nbsp;
                    </td>
                    <td valign="top">
                        <asp:DropDownList ID="cmbSubCategory" runat="server">
                            <asp:ListItem Value="0">Select SubCategory</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr class="tableInnerTr">
                    <td width="20%" align="right">
                        Product Sequence 1*&nbsp;
                    </td>
                    <td valign="top">
                                           
                        <asp:DropDownList ID="cmbSequence1" runat="server"  onchange="CheckSequenceValidation(1);">
                            <asp:ListItem Value="0">Select Sequence 1</asp:ListItem>
                            <asp:ListItem Value="CM">Category</asp:ListItem>
                            <asp:ListItem Value="SCML1">Sub Category Level 1</asp:ListItem>
                            <asp:ListItem Value="SCML2">Sub Category Level 2</asp:ListItem>
                            <asp:ListItem Value="SCML3">Sub Category Level 3</asp:ListItem>
                            <asp:ListItem Value="PM">Product</asp:ListItem>
                            <asp:ListItem Value="BM">Brand</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                 <tr class="tableInnerTr">
                    <td width="20%" align="right">
                        Product Sequence 2&nbsp;
                    </td>
                    <td valign="top">
                    <%--onchange="CheckSequenceValidation(2);"--%>
                        <asp:DropDownList ID="cmbSequence2" runat="server" onchange="CheckSequenceValidation(2);">
                            <asp:ListItem Value="0">Select Sequence 2</asp:ListItem>
                            <asp:ListItem Value="CM">Category</asp:ListItem>
                            <asp:ListItem Value="SCML1">Sub Category Level 1</asp:ListItem>
                            <asp:ListItem Value="SCML2">Sub Category Level 2</asp:ListItem>
                            <asp:ListItem Value="SCML3">Sub Category Level 3</asp:ListItem>
                            <asp:ListItem Value="PM">Product</asp:ListItem>
                            <asp:ListItem Value="BM">Brand</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                  <tr class="tableInnerTr">
                    <td width="20%" align="right">
                        Product Sequence 3&nbsp;
                    </td>
                    <td valign="top">
                        <asp:DropDownList ID="cmbSequence3" runat="server"  onchange="CheckSequenceValidation(3);" >
                            <asp:ListItem Value="0">Select Sequence 3</asp:ListItem>
                            <asp:ListItem Value="CM">Category</asp:ListItem>
                            <asp:ListItem Value="SCML1">Sub Category Level 1</asp:ListItem>
                            <asp:ListItem Value="SCML2">Sub Category Level 2</asp:ListItem>
                            <asp:ListItem Value="SCML3">Sub Category Level 3</asp:ListItem>
                            <asp:ListItem Value="PM">Product</asp:ListItem>
                            <asp:ListItem Value="BM">Brand</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr class="tableInnerTr">
                    <td width="20%" align="right">
                        Product Sequence 4&nbsp;
                    </td>
                    <td valign="top">
                        <asp:DropDownList ID="cmbSequence4" runat="server"  onchange="CheckSequenceValidation(4);" >
                            <asp:ListItem Value="0">Select Sequence 4</asp:ListItem>
                            <asp:ListItem Value="CM">Category</asp:ListItem>
                            <asp:ListItem Value="SCML1">Sub Category Level 1</asp:ListItem>
                            <asp:ListItem Value="SCML2">Sub Category Level 2</asp:ListItem>
                            <asp:ListItem Value="SCML3">Sub Category Level 3</asp:ListItem>
                            <asp:ListItem Value="PM">Product</asp:ListItem>
                            <asp:ListItem Value="BM">Brand</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                 <tr class="tableInnerTr">
                    <td width="20%" align="right">
                        Product Sequence 5&nbsp;
                    </td>
                    <td valign="top">
                        <asp:DropDownList ID="cmbSequence5" runat="server" onchange="CheckSequenceValidation(5);" >
                            <asp:ListItem Value="0">Select Sequence 5</asp:ListItem>
                            <asp:ListItem Value="CM">Category</asp:ListItem>
                            <asp:ListItem Value="SCML1">Sub Category Level 1</asp:ListItem>
                            <asp:ListItem Value="SCML2">Sub Category Level 2</asp:ListItem>
                            <asp:ListItem Value="SCML3">Sub Category Level 3</asp:ListItem>
                            <asp:ListItem Value="PM">Product</asp:ListItem>
                            <asp:ListItem Value="BM">Brand</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                 <tr class="tableInnerTr">
                    <td width="20%" align="right">
                        Product Sequence 6&nbsp;
                    </td>
                    <td valign="top">
                        <asp:DropDownList ID="cmbSequence6" runat="server" onchange="CheckSequenceValidation(6);"  >
                            <asp:ListItem Value="0">Select Sequence 6</asp:ListItem>
                            <asp:ListItem Value="CM">Category</asp:ListItem>
                            <asp:ListItem Value="SCML1">Sub Category Level 1</asp:ListItem>
                            <asp:ListItem Value="SCML2">Sub Category Level 2</asp:ListItem>
                            <asp:ListItem Value="SCML3">Sub Category Level 3</asp:ListItem>
                            <asp:ListItem Value="PM">Product</asp:ListItem>
                            <asp:ListItem Value="BM">Brand</asp:ListItem>
                        </asp:DropDownList>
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
        </ContentTemplate>
    </asp:UpdatePanel>
    <asp:HiddenField ID="HdnCount" runat="server" Value="0" />
    </form>
</body>
</html>
