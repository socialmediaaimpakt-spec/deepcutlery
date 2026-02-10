<%@ page language="C#" autoeventwireup="true" inherits="ImageManagementManage, App_Web_imagemanagementmanage.aspx.ae4f2567" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script type="text/javascript" language="javascript">
			function validate() 
			{
				var doc = document.forms[0];
				var fileExt = Right(Trim(doc.ImgTL.value),3);
				var ObjImageType = document.getElementById("cmbImageType");
				var FilterType = ObjImageType.getAttribute("FilterType" + document.getElementById("cmbImageType").selectedIndex.toString());
				
				if(document.getElementById("cmbImageType").value == 0)
		        {
		            alert("Please Select Image Type.");
		            document.getElementById("cmbImageType").focus();
		            return false;
		        }
		        
		        
		        
		        
		        var pnlCategory = document.getElementById("pnlCategory");
		      
		        if (pnlCategory != null)
		        
			    {
			        if(document.getElementById("cmbCategory").selectedIndex == 0)
			        {
			            var lblCategory=document.getElementById("lblCategory").innerText;
			            alert("Please " + lblCategory);
		                document.getElementById("cmbCategory").focus();
		                return false;
		            }
			    }
			    
			    var pnlSubCategory = document.getElementById("pnlSubCategory");
		      
		        if (pnlSubCategory != null)
		        
			    {
			        if(document.getElementById("cmbSubCategory").selectedIndex == 0)
			        {
			            alert("Please Select Sub Category");
		                document.getElementById("cmbSubCategory").focus();
		                return false;
		            }
			    }
//			     if (document.getElementById('<=pnlSubCategory.ClientID%>') != null && document.getElementById("cmbSubCategory").selectedIndex == 0)
//		        
//			    {
//			        alert(document.getElementById("cmbImageType").value);
//		            document.getElementById("cmbSubCategory").focus();
//		            return false;
//			    }


			    if (document.getElementById("cmbRecord").selectedIndex == 0)
		        {
		            alert("Please Select Record.");
		            document.getElementById("cmbRecord_TextBox").focus();
		            return false;
		        }
		        if (Trim(doc.txtCaptionName.value) == "") 
		        {
			        alert("Please Enter Caption Name.");
			        document.forms[0].txtCaptionName.focus();
			        return false;
		        }
				if (doc.ImgTL.value == "") 
				{
					alert("Please Select File...");
					doc.ImgTL.focus();
					return false;
				}				
				if(document.getElementById("hdnHeightWidth").value != 'Doc')
				{
			       if (fileExt.toLowerCase() == "jpg") 
			       {	
				       return true;	
			       }
			       else if (fileExt.toLowerCase() == "gif")
			       {   
			           return true;
			       }
			       else if (fileExt.toLowerCase() == "png")
			       {   
			           return true;
			       }
			       else if (fileExt.toLowerCase() == "pdf")
			       {   
			           return true;
			       }
			       else
			       {
			           alert(" File Extension Should Be Either JPG,GIF or PNG ");
			           return false;
			       }
			   }
			   else
		       {
		           return true;
		       }
			}				
    </script>

    <script language="vbscript">
		function check()			
			bulletin=split(frmbulletin.boardfile.value,"\")
			document.frmbulletin.hidpath.value =bulletin(ubound(bulletin))
		End function
		function suppresskey()
			window.event.returnValue=false
		End function
    </script>

</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0">
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
    </asp:ToolkitScriptManager>
    <asp:UpdatePanel ID="InsertUpdatePanel" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <table id="Table2" cellspacing="0" cellpadding="0" width="100%" align="center">
                <tr>
                    <td align="center">
                        <table id="tblMain" cellspacing="1" cellpadding="1" width="99%" align="center" class="tablebg">
                            <tr>
                                <td class="tablebg" colspan="2">
                                    <b>Image / Document Management Details</b>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    Select Image / Document Type*&nbsp;
                                </td>
                                <td valign="top">
                                    <asp:DropDownList ID="cmbImageType" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbImageType_SelectedIndexChanged">
                                    </asp:DropDownList><asp:HiddenField runat="server" ID="hdnHeightWidth" Value="0" />
                                   
                                </td>
                            </tr>
                          
                                <asp:Panel ID="pnlCategory" runat="server" Visible="false">
                                    <tr class="tableInnerTr">
                                        <td width="20%" align="right">
                                            <asp:Label ID="lblCategory" runat="server" Text="Select Category*"></asp:Label>&nbsp;
                                        </td>
                                        <td valign="top">
                                            <asp:DropDownList ID="cmbCategory" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbCategory_SelectedIndexChanged">
                                            </asp:DropDownList>
                                        </td>
                                    </tr>
                                </asp:Panel>
                           
                            <asp:Panel ID="pnlSubCategory" runat="server" Visible="false">
                                <tr class="tableInnerTr">
                                    <td width="20%" align="right">
                                        Select Sub Category&nbsp;
                                    </td>
                                    <td valign="top">
                                        <asp:DropDownList ID="cmbSubCategory" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbSubCategory_SelectedIndexChanged">
                                            <asp:ListItem Value="0">Select Sub Category</asp:ListItem>
                                        </asp:DropDownList>
                                        <asp:HiddenField ID="HdnSubCatId" runat="server" Value="0" />
                                     </td>
                                </tr>
                            </asp:Panel>
                            <asp:Panel ID="pnlProduct" runat="server" Visible="false">
                                <tr class="tableInnerTr">
                                    <td width="20%" align="right">
                                        Select Product*&nbsp;
                                    </td>
                                    <td valign="top">
                                        <asp:DropDownList ID="cmbProduct" runat="server" AutoPostBack="true" OnSelectedIndexChanged="cmbProduct_SelectedIndexChanged">
                                            <asp:ListItem Value="0">Select Product</asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                </tr>
                            </asp:Panel>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    Select
                                    <asp:Label ID="lblHeading" runat="server" Text="Record"></asp:Label>*&nbsp;
                                </td>
                                <td valign="top">
                                    <asp:ComboBox ID="cmbRecord" Width="300px" runat="server" DropDownStyle="DropDownList"
                                        AutoCompleteMode="SuggestAppend" CaseSensitive="false" MaxLength="0" RenderMode="Inline"
                                        AutoPostBack="true" CssClass="WindowsStyle" OnSelectedIndexChanged="cmbRecord_SelectedIndexChanged">
                                    </asp:ComboBox>
                                </td>
                            </tr>
                            <tr class="tableInnerTr">
                                <td width="20%" align="right">
                                    Caption Name*&nbsp;
                                </td>
                                <td valign="top">
                                    <asp:TextBox ID="txtCaptionName" runat="server" MaxLength="100" Width="300px"></asp:TextBox>
                                    &nbsp;<b>
                                        <asp:Label ID="lblDetails" runat="server"></asp:Label></b>
                                </td>
                            </tr>
                        </table>
                        <asp:UpdateProgress runat="server" ID="UpdateProgress1" DynamicLayout="true">
                            <ProgressTemplate>
                                <img id="Img1" runat="Server" src="../Images/wait.gif" alt="" />
                                Please wait...
                            </ProgressTemplate>
                        </asp:UpdateProgress>
                    </td>
                </tr>
            </table>
        </ContentTemplate>
    </asp:UpdatePanel>
    <table id="Table1" cellspacing="1" cellpadding="1" width="99%" align="center" class="tablebg">
        <tr class="tableInnerTr">
            <td width="20%" align="right">
                Select File*&nbsp;
            </td>
            <td valign="top">
                <%--<asp:FileUpload ID="ImgTL" BackColor="#dddddd" BorderColor="#dddddd" Enabled="true"
                    EnableTheming="false" EnableViewState="false" Font-Bold="false" Font-Italic="false"
                    ForeColor="#dddddd" runat="server" SkinID="string" ToolTip="Select Image" Visible="true"
                    Height="20px" onkeypress="suppresskey()" style="border-top-style: groove;
                    border-right-style: groove; border-left-style: groove; height: 20px; border-bottom-style: groove" />--%>
                <input onkeypress="suppresskey()" id="ImgTL" type="file" size="45" height="20px"
                    name="fileUpload" runat="server" /><asp:CheckBox runat="server" Text="Resize Image" ID="CbxResize" />
                <asp:DropDownList ID="ddlresizeBy" runat="server">
                    <asp:ListItem>width</asp:ListItem>
                    <asp:ListItem>height</asp:ListItem>
                </asp:DropDownList>
            </td>
        </tr>
        <tr class="tableInnerTr">
            <td align="center" colspan="2">
                <asp:Button ID="BtnSubmit" CssClass="submit" runat="server" Height="25px" Width="80px"
                    Text="Upload" OnClick="BtnSubmit_Click"></asp:Button>
                <%--<asp:Button ID="BtnVerify" CssClass="submit" runat="server" Height="25px" Width="80px"
                    Text="Verify" OnClick="BtnVerify_Click"></asp:Button>    
                    <asp:Button ID="btnImageVerification" CssClass="submit" runat="server" Height="25px" Width="80px"
                    Text="Verify" OnClick="btnImageVerification_Click"></asp:Button>   --%> 
            </td>
        </tr>
       <%--<tr class="tableInnerTr">
            <td align="center" width="50%" height="200px" align="left">
                <asp:Literal ID="ltlImageNoExist" runat="server"  ></asp:Literal>
            </td>
            <td align="center" width="50%" height="200px" align="left">
                <asp:Literal ID="ltlImageMismatch" runat="server" ></asp:Literal>
            </td>
        </tr>  --%>
        
    </table>
    </form>
</body>
</html>
