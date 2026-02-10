<%@ page language="C#" autoeventwireup="true" inherits="ImportClientData, App_Web_importclientdata.aspx.ae4f2567" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">

    <script language="javascript" type="text/javascript">
        var glblFilename; //glbl - Global variable for filename.
        function getUploadFileName(varFilename) {
            glblFilename = varFilename;
        }

        function validateSpecialCharactersDocument(glblFilename) {
            if (glblFilename != null) {
                var fileName = glblFilename; //file.value;
                //Setting the extension array for diff. type of text files 

                // .jpg .gif  .png  XLS .doc  .txt  .pdf
                var extArray = new Array(".XLS", ".xls");

                //getting the file name
                while (fileName.indexOf("\\") != -1)
                    fileName = fileName.slice(fileName.indexOf("\\") + 1);
                //-------------------------------      

                var FileNamesplit = fileName.split(".");
                var FileNameNoExt = FileNamesplit[0];
                if (FileNameNoExt.length > 50) {
                    alert("File name Should be 50 Characters.")
                    return false;
                }

                var iChars = "!@#$%^*()+=[]\\\';,./{}|\":<>?~`";
                for (var i = 0; i < FileNameNoExt.length; i++) {
                    if (iChars.indexOf(FileNameNoExt.charAt(i)) != -1) {
                        alert("Special characters in file name is not allowed");
                        return false;
                    }
                }
                //Getting the file extension                     
                var ext = fileName.slice(fileName.indexOf(".")).toLowerCase();

                //matching extension with our given extensions.
                for (var i = 0; i < extArray.length; i++) {
                    if (extArray[i] == ext) {
                        return true;
                    }
                }

                alert("Please only upload files that end in types:  " + (extArray.join("  ")) + "\nPlease select a new " + "file to upload and submit again.");
               
                return false;
            }
            else {
                alert("Please Select the File.");
                return false;
            }

        }


        
    </script>

</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0">
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
    </asp:ToolkitScriptManager>
    <table id="Table1" cellspacing="1" cellpadding="1" width="99%" align="center" class="tablebg">
        <tr>
            <td class="tablebg" colspan="2">
                <b>Import Data</b>
            </td>
        </tr>
        <tr class="tableInnerTr" >
         <td width="20%" align="right" >
                 <%=Session["SearchName"]%> Type&nbsp;
            </td>
            <td >
               
                <asp:DropDownList ID="ddlMemberTypeCode" runat="server">
                </asp:DropDownList>
            </td>
        </tr>
        <tr class="tableInnerTr">
            <td width="20%" align="right">
                Select File*&nbsp;
            </td>
            <td valign="top">
                <asp:FileUpload CssClass="more" runat="server" ID="txtFileUpload" onchange="validateSpecialCharactersDocument(this.value);" onpaste="return false;" OnKeyPress="return false;"></asp:FileUpload>
                <span style="font-family: Verdana; font-size: 10px; color: Gray">[Please only upload files that end in types:".XLS",".xls"]</span>
            </td>
        </tr>
        <tr class="tableInnerTr">
            <td align="center" colspan="2">
                <br />
                <a href="../../MemberExcelSample/MemberList.xls" style="font-family: Verdana; font-size: 10px; font-weight: normal; color: #3333FF">Please Cilck Here To Download Sample Excel File</a>
                <br />
            </td>
        </tr>
        <asp:UpdateProgress runat="server" ID="UpdatePanelProgress" DynamicLayout="true">
            <ProgressTemplate>
                <img id="ImgWait" runat="Server" src="../Images/ajax-loader.gif" alt="" />
                Please Wait...
            </ProgressTemplate>
        </asp:UpdateProgress>
        <tr class="tableInnerTr">
            <td align="center" colspan="2">
                <asp:Button ID="btnSubmit" CssClass="submit" Text="Import" Width="100px" runat="server" OnClick="btnSubmit_Click1" />
            </td>
        </tr>
    </table>
    </form>
</body>
</html>
