<%@ page language="C#" autoeventwireup="true" inherits="AdminMemberDetails, App_Web_adminmemberdetails.aspx.7ef3e6ab" enableEventValidation="false" viewStateEncryptionMode="Never" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>..:: DreamSoft Admin Panel ::..</title>
    <style>
        .blue-txt
        {
            font-family: Tahoma;
            font-size: 11px;
            color: #076cab;
            font-weight: bold;
        }
        .txtlarge
        {
            font-size: 13px;
            color: #000000;
            font-weight: bold;
        }
        .td
        {
            background-color: #FFFFFF;
        }
    </style>

    <script language="javascript" src="../Include/js_functions.js"> </script>

    <link href="../Include/AdminStyle.css" type="text/css" rel="stylesheet">
</head>
<body bottommargin="0" leftmargin="0" topmargin="0" rightmargin="0">
    <form id="form1" runat="server">
    <asp:ToolkitScriptManager runat="Server" EnablePartialRendering="true" ID="ScriptManager1" />
    <br />
    <table width="900" align="center" cellpadding="0" cellspacing="0">
        <tr>
            <td valign="top">
                <table width="99%" align="center" cellpadding="0" cellspacing="0">
                    <tr>
                        <td height="300" valign="top">
                            <table width="98%" align="center" cellspacing="0">
                                <tr>
                                    <td valign="top" class="heading1">
                                        <b>
                                            <%=Session["Name"]%></b>
                                    </td>
                                </tr>
                                <tr>
                                    <td valign="top">
                                        <br />
                                        <table width="90%" align="center" cellpadding="3" cellspacing="1">
                                            <tr>
                                                <td valign="top" width="10%">
                                                    <asp:Panel ID="pnlusercontrol" runat="server" Visible="false">
                                                        <table width="180" cellpadding="0" cellspacing="0">
                                                            <tr>
                                                                <td>
                                                                    <table width="96%" align="center" cellpadding="1" cellspacing="1" class="tablebg1">
                                                                        <tr class="td">
                                                                            <td width="16%" align="center">
                                                                                <img src="../Images/member.jpg" width="25" height="25" />
                                                                            </td>
                                                                            <td width="84%" class="blue-txt">
                                                                                <a id="Mem" runat="server" class="blue-txt">Personal Details</a>
                                                                            </td>
                                                                        </tr>
                                                                        <tr class="td">
                                                                            <td align="center">
                                                                                <img src="../Images/father.jpg" width="25" height="25" />
                                                                            </td>
                                                                            <td class="blue-txt">
                                                                                <a id="Father" runat="server" class="blue-txt">Father Details</a>
                                                                            </td>
                                                                        </tr>
                                                                        <tr class="td">
                                                                            <td align="center">
                                                                                <img src="../Images/spouse.jpg" width="25" height="25" />
                                                                            </td>
                                                                            <td class="blue-txt">
                                                                                <a id="Spouse" runat="server" class="blue-txt">Spouse Details</a>
                                                                            </td>
                                                                        </tr>
                                                                        <tr class="td">
                                                                            <td align="center">
                                                                                <img src="../Images/child.jpg" width="25" height="25" />
                                                                            </td>
                                                                            <td class="blue-txt">
                                                                                <a id="Child" runat="server" class="blue-txt">Child Details</a>
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </asp:Panel>
                                                    &nbsp;&nbsp;&nbsp;&nbsp;
                                                    <asp:Literal ID="LitMemberImage" runat="server"></asp:Literal>
                                                </td>
                                                <td>
                                                    <asp:Panel ID="pnlMember" runat="server" Visible="false">
                                                        <table width="100%" cellpadding="3" cellspacing="1" class="tablebg1">
                                                            <tr>
                                                                <td colspan="2" style="text-align: left" color="#FFFFFF" class="txtlarge">
                                                                    Personal Details
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td width="175px" class="tableInnerTr">
                                                                    Name
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lblnm" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    Address
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lbladd" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    Country
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lblcountry" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    City
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lblcity" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    State
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lblstate" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    PinCode
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lblpincode" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    Area
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lblarea" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    Email Address
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Literal ID="litmailid" runat="server"></asp:Literal>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    Mobile No.
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lblmob" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    TelNo
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lbltelno" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    DOB
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lbldob" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    Anniversay Date
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lblAnv" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    WebAddress
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lblweb" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    Blood Group
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lblBloodGp" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    Qualification
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lblquali" runat="server"></asp:Label>
                                                                    &nbsp;&nbsp;&nbsp;
                                                                    <asp:Label ID="lblqualidet" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    FaceBook Url
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lblfacebk" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    Twitter Url
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lbltwit" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td colspan="2" style="text-align: left" class="txtlarge">
                                                                    Professional Details
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    Company Name
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lblcompanyName" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    Company Address:
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lblComapanyAddress" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    Occupation
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lbloccu" runat="server"></asp:Label>
                                                                    &nbsp;&nbsp;
                                                                    <asp:Label ID="lbloccudet" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    Specialization
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lblspecialization" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    Office Tel No.
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lblofficeTel" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td class="tableInnerTr">
                                                                    Office Fax No.
                                                                </td>
                                                                <td class="tableInnerTr">
                                                                    <asp:Label ID="lblofficeFax" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td>
                                                                    &nbsp;
                                                                </td>
                                                                <td>
                                                                    &nbsp;
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </asp:Panel>
                                                    <asp:Panel ID="pnlFamily" runat="server" Visible="false">
                                                        <table width="95%" class="bottombg" cellpadding="3" cellspacing="1">
                                                            <asp:Literal ID="MemberDet" runat="server"></asp:Literal>
                                                        </table>
                                                    </asp:Panel>
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
    </form>
</body>
</html>
