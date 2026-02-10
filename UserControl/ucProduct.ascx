<%@ Control Language="C#" AutoEventWireup="true" Inherits="UserControl_ucProduct, App_Web_ucproduct.ascx.6be62623" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<asp:UpdatePanel ID="UpdatePanelDisplay" runat="server" UpdateMode="Always">
    <contenttemplate>

        <script type="text/javascript">

    function PageScroll() {
        window.scrollTo(0, 0);
    }

        </script>

        <style type="text/css">
            .popUpStyle
            {
                background-color: #333;
                filter: alpha(opacity=40);
                opacity: 0.9;
                margin-top: 0px;
                border-width: 0px;
                border-style: solid;
                border-color: #191919;
                padding: 11px;
                width: 600px;
                height: 650px;
            }
        </style>
        <asp:HiddenField ID="hdnPID" runat="server" />
        <table width="98%" align="center" cellpadding="0">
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
                                                    ImageUrl="~/Images/previous.jpg" ToolTip="First"></asp:ImageButton>
                                                <asp:ImageButton ID="cmdPrev" runat="server" Text=" &#8249; " OnClick="cmdPrev_Click"
                                                    class="pager" ImageUrl="~/Images/left.jpg" ToolTip="Previous"></asp:ImageButton>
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
            OnItemCommand="DLProduct_ItemCommand" RepeatLayout="Table" EnableViewState="True"
            BorderStyle="Solid" BorderWidth="0px" Style="width: 100%" HorizontalAlign="Center">
            <SeparatorStyle HorizontalAlign="Left" />
            <ItemTemplate>
                <div class="category-products" style="width: 280px;">
                    <ul class="products-grid">
                        <li class="item col-lg-11 col-md-11 col-sm-11 col-xs-12">
                            <div class="col-item">
                                <div class="item-inner">
                                    <div class="item-img">
                                        <div class="item-img-info">
                                            <asp:LinkButton ID="href1" CssClass="example-image-link product-image" CommandName="Click"
                                                CommandArgument='<%# Eval(ctrBook + "Id") %>' runat="server">
                                                <asp:Image ID="ImgBtn" runat="server" ImageUrl='<%#"../"+ ctrFolderName + "Thumbnail/" + Eval("ImageName") %>'
                                                    ToolTip='<%# Eval(ctrBook + "Name") %>' />
                                            </asp:LinkButton>
                                        </div>
                                        
                                    </div>
                                    <div class="item-info">
                                        <div class="info-inner">
                                            <div class="item-title">
                                                <asp:LinkButton ID="lbName" CssClass="example-image-link product-image" CommandName="Click"
                                                    CommandArgument='<%# Eval(ctrBook + "Id") %>' runat="server" Text='<%# Eval(ctrBook + "Name") %>'></asp:LinkButton>
                                                <%--<asp:Label runat="server" ID="lblProductName" Text='<%# Eval(ctrBook + "Name") %>'></asp:Label>--%>
                                                <asp:HiddenField ID="hdnId" runat="server" Value='<%# Eval(ctrBook + "Id") %>' />
                                            </div>
                                        </div>
                                        <div class="actions">
                                            <asp:Button ID="imgageBtn" runat="server" Text="View Details" CommandName="Click"
                                                CommandArgument='<%# Eval(ctrBook + "Id") %>' CssClass="button btn-cart" OnClientClick="PageScroll();" />
                                        </div>
                                    </div>
                                </div>
                                
                            </div>
                           
                        </li>
                        
                    </ul>
                </div>
            </ItemTemplate>
            <ItemStyle HorizontalAlign="Left" VerticalAlign="Top"/>
        </asp:DataList>
        </div>
        <asp:Panel ID="pnlNoData" runat="server" Visible="false">
            <img id="ImgNoData" runat="Server" src="../Images/nodata.jpg" title="No Data Available" />
        </asp:Panel>
        <asp:Button runat="server" ID="btnShowModalPopup" Style="display: none" />
        <asp:ModalPopupExtender ID="ModalPopupExtender1" runat="server" TargetControlID="btnShowModalPopup"
            PopupControlID="divPopUp" BackgroundCssClass="popUpStyle" PopupDragHandleControlID="panelDragHandle"
            DropShadow="true" />
        <br />
        <div class="popUpStyle" id="divPopUp" style="display: none; width: 600px; height: 650px;">
            <div align="right">
                <asp:ImageButton ID="btnClose" runat="server" ImageUrl="~/images/close.png"
                    ToolTip="Close" /></div>
            <asp:GridView ID="DLProduct1" runat="server" AllowPaging="true" PagerSettings-Mode="NextPrevious"
                PagerSettings-NextPageImageUrl="~/images/next.png" PagerSettings-PreviousPageImageUrl="~/images/previous.png"
                PagerSettings-Position="Top" PagerStyle-HorizontalAlign="center" Style="width: 100%;
                background-color: #fff;" ShowHeader="false" ShowFooter="false" OnPageIndexChanging="ChangePage"
                AutoGenerateColumns="false" GridLines="None">
                <Columns>
                    <asp:TemplateField ItemStyle-VerticalAlign="Top" ItemStyle-HorizontalAlign="Center">
                        <ItemTemplate>
                            <table width="100%" align="center">
                                <tr>
                                    <td align="center" valign="top">
                                        <asp:Image ID="ImgBtn1" runat="server" ImageUrl='<%# "~/ProductMultiImage/" + Eval("ImageName") %>'
                                            border="0" Style="border-bottom: solid 8px white; border-right: solid 8px white;
                                            border-top: solid 8px white; border-left: solid 8px white;" Width="570px" Height="570px"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="center" valign="top">
                                        <asp:Label runat="server" ID="lblProductName" Text='<%# Eval("ProductName") %>'></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="left" valign="top">
                                        <asp:Label runat="server" ID="lblDesc" Text='<%# Eval("ProductDetails") %>'></asp:Label>
                                    </td>
                                </tr>
                            </table>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
        <table width="98%" align="center" cellpadding="0">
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
    </contenttemplate>
</asp:UpdatePanel>
