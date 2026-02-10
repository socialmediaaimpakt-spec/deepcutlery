<%@ control language="C#" autoeventwireup="true" inherits="UserControl_ucCategory, App_Web_uccategory.ascx.6be62623" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Assembly="AjaxControls" Namespace="AjaxControls" TagPrefix="asp" %>
<asp:UpdatePanel ID="UpdatePanelDisplay" runat="server" UpdateMode="Always">
    <ContentTemplate>
        <table width="100%" align="center" cellpadding="0">
            <tr>
                <td align="left" width="100%">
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
                                            <td width="30%" align="left">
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
        <div id="featured1" style="width: 100%; overflow: auto;">
        <asp:DataList ID="DLProduct" runat="server" RepeatColumns="3" RepeatDirection="Horizontal"
            RepeatLayout="Table" EnableViewState="False" BorderStyle="Solid" BorderWidth="0px"
            Style="width: 100%" HorizontalAlign="Center">
            <SeparatorStyle HorizontalAlign="Left"/>
            <ItemTemplate>
                <div class="category-products" style="width: 280px;">
                    <ul class="products-grid">
                        <li class="item col-lg-11 col-md-11 col-sm-11 col-xs-12">
                            <div class="col-item">
                                <div class="item-inner">
                                    <div class="item-img">
                                        <div class="item-img-info">
                                            <a href='<%#ctrURL + Cryptography.Encrypt(Convert.ToString(Eval(ctrBook + "Id"))) %>'
                                                class="product-image">
                                                <asp:Image ID="ImgBtn" runat="server" ImageUrl='<%#"../"+ ctrFolderName + "Thumbnail/" + Eval("ImageName") %>'
                                                    ToolTip='<%# Eval(ctrBook + "Name") %>' /></a>
                                        </div>
                                    </div>
                                    <div class="item-info">
                                        <div class="info-inner">
                                            <div class="item-title">
                                                <a href='<%#ctrURL + Cryptography.Encrypt(Convert.ToString(Eval(ctrBook + "Id"))) %>'>
                                                    <asp:Label runat="server" ID="lblProductName" Text='<%# Eval(ctrBook + "Name") %>'></asp:Label></a>
                                            </div>
                                        </div>
                                        <div class="actions">
                                            <button type="button" title="Add to Cart" class="button btn-cart">
                                                <a href='<%#ctrURL + Cryptography.Encrypt(Convert.ToString(Eval(ctrBook + "Id"))) %>'>
                                                    View Details</a>
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </li>
                    </ul>
                </div>
            </ItemTemplate>
            <ItemStyle HorizontalAlign="center" VerticalAlign="Top" BorderWidth="0px" />
        </asp:DataList>
        </div>
        <asp:Panel ID="pnlNoData" runat="server" Visible="false">
            <img id="ImgNoData" runat="Server" src="../Images/nodata.jpg" title="No Data Available" />
        </asp:Panel>
        <table width="100%" align="center" cellpadding="0">
            <tr>
                <td align="left" width="100%">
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
                                            <td width="30%" align="left">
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
