<%@ control language="C#" autoeventwireup="true" inherits="UserControl_ucContent, App_Web_uccontent.ascx.6be62623" %>
<%--<link href="../Include/Frontstyle.css" rel="stylesheet" type="text/css" />--%>
<asp:UpdatePanel ID="UpdatePanelDisplay" runat="server" UpdateMode="Always">
    <ContentTemplate>
        <table width="100%" align="center" cellpadding="0">
            <tr>
                <td align="right" width="100%">
                    <asp:Panel ID="pnlPaging" runat="server" Visible="True">
                        <table width="252" align="right" cellpadding="3" cellspacing="1" class="page-brd">
                            <tr>
                                <td class="tablegreybg">
                                    <table width="100%" align="center" cellspacing="0">
                                        <tr>
                                            <td width="30%" height="25" align="right">
                                                <asp:ImageButton ID="cmdFirst" runat="server" Text=" &laquo; " OnClick="cmdFirst_Click"
                                                    class="title" ImageUrl="~/Images/previous.jpg" ToolTip="First"></asp:ImageButton>
                                                <asp:ImageButton ID="cmdPrev" runat="server" Text=" &#8249; " OnClick="cmdPrev_Click"
                                                    class="title" ImageUrl="~/Images/left.jpg" ToolTip="Previous"></asp:ImageButton>
                                            </td>
                                            <td width="40%" align="center" class="txtblack">
                                                <asp:DataList ID="dlPaging" runat="server" RepeatDirection="Horizontal" OnItemCommand="dlPaging_ItemCommand"
                                                    OnItemDataBound="dlPaging_ItemDataBound">
                                                    <ItemTemplate>
                                                        <asp:LinkButton ID="lnkbtnPaging" runat="server" CssClass="txtblack" CommandArgument='<%# Eval("PageIndex") %>'
                                                            CommandName="Paging" Text='<%# Eval("PageText") %>'></asp:LinkButton>&nbsp;
                                                    </ItemTemplate>
                                                </asp:DataList>
                                            </td>
                                            <td width="40%" align="left">
                                                <asp:ImageButton ID="cmdNext" runat="server" Text=" &#8250; " OnClick="cmdNext_Click"
                                                    class="title" ImageUrl="~/Images/right.jpg" ToolTip="Next"></asp:ImageButton>
                                                <asp:ImageButton ID="cmdLast" runat="server" Text=" &raquo; " OnClick="cmdLast_Click"
                                                    class="title" ImageUrl="~/Images/last.jpg" ToolTip="Last"></asp:ImageButton>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>
            </tr>
        </table>
        <asp:UpdateProgress runat="server" ID="UpdatePanelProgress" DynamicLayout="true">
            <ProgressTemplate>
                <img id="ImgWait" runat="Server" src="../Images/wait.gif" alt="" />
                Please Wait...
            </ProgressTemplate>
        </asp:UpdateProgress>
        <asp:DataList ID="DLProduct" runat="server" RepeatColumns="1" RepeatDirection="Horizontal"
            Width="100%" BorderColor="#336699" BorderStyle="Solid" BorderWidth="0px" HorizontalAlign="center"
            CellPadding="0" CellSpacing="0" OnItemDataBound="DLProduct_ItemDataBound">
            <SeparatorStyle HorizontalAlign="Left" BorderColor="Black" BorderStyle="Solid" />
            <ItemTemplate>
                <asp:Literal ID="litContent" runat="server" Text='<%#Eval("EventDetails") %>' />
            </ItemTemplate>
            <ItemStyle HorizontalAlign="Left" VerticalAlign="Top" Width="20%" />
        </asp:DataList>
        <asp:Panel ID="pnlNoData" runat="server" Visible="false">
            <table width="98%" cellpadding="0" cellspacing="0" border="0">
                <tr>
                    <td valign="top" align="center">
                        <img id="ImgNoData" runat="Server" src="../Images/nodata.jpg" title="No Data Available" />
                    </td>
                </tr>
            </table>
        </asp:Panel>
        </td> </tr> </table>
        <table width="100%" align="center" cellpadding="0">
            <tr>
                <td align="right" width="100%">
                    <asp:Panel ID="pnlPagingBottom" runat="server" Visible="True">
                        <table width="252" align="right" cellpadding="3" cellspacing="1" class="page-brd">
                            <tr>
                                <td class="tablegreybg">
                                    <table width="100%" align="center" cellspacing="0">
                                        <tr>
                                            <td width="30%" height="25" align="right">
                                                <asp:ImageButton ID="cmdFirstBottom" runat="server" Text=" &laquo; " OnClick="cmdFirst_Click"
                                                    class="title" ImageUrl="~/Images/previous.jpg" ToolTip="First"></asp:ImageButton>
                                                <asp:ImageButton ID="cmdPrevBottom" runat="server" Text=" &#8249; " OnClick="cmdPrev_Click"
                                                    class="title" ImageUrl="~/Images/left.jpg" ToolTip="Previous"></asp:ImageButton>
                                            </td>
                                            <td width="40%" align="center" class="txtblack">
                                                <asp:DataList ID="dlPagingBottom" runat="server" RepeatDirection="Horizontal" OnItemCommand="dlPaging_ItemCommand"
                                                    OnItemDataBound="dlPaging_ItemDataBound">
                                                    <ItemTemplate>
                                                        <asp:LinkButton ID="lnkbtnPaging" runat="server" CssClass="txtblack" CommandArgument='<%# Eval("PageIndex") %>'
                                                            CommandName="Paging" Text='<%# Eval("PageText") %>'></asp:LinkButton>&nbsp;
                                                    </ItemTemplate>
                                                </asp:DataList>
                                            </td>
                                            <td width="40%" align="left">
                                                <asp:ImageButton ID="cmdNextBottom" runat="server" Text=" &#8250; " OnClick="cmdNext_Click"
                                                    class="title" ImageUrl="~/Images/right.jpg" ToolTip="Next"></asp:ImageButton>
                                                <asp:ImageButton ID="cmdLastBottom" runat="server" Text=" &raquo; " OnClick="cmdLast_Click"
                                                    class="title" ImageUrl="~/Images/last.jpg" ToolTip="Last"></asp:ImageButton>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>
            </tr>
        </table>
    </ContentTemplate>
</asp:UpdatePanel>
