<%@ control language="C#" autoeventwireup="true" inherits="UserControl_ucTop1, App_Web_uctop.ascx.6be62623" %>
<link rel="stylesheet" type="text/css" href="nav/styles.css" media="all" />
<link rel="stylesheet" type="text/css" href="nav/demo.css" media="all" />
<!-- jQuery lib from google server ===================== -->

<script src="nav/js/jquery-1.7.2.min.js"></script>

<style type="text/css">
    .parent_menu
    {
        /*width: 180px;*/
        padding: 0 10px;
        background-color: #fff;
        color: #444;
        text-align: left;
        margin-right: 20px;
        margin-bottom: 2px;
        font: "Open Sans" Arial, Helvetica, sans-serif;
        font-weight: 600;
        font-size: 13px;
        z-index: 9999;
        height: 40px;
    }
     .parent_menu:hover
    {
        background-color: #fff;
        z-index: 9999;
        color: #777;
        margin-right: 20px;
        padding: 0 10px;


    }
    .child_menu
    {
        width: 298px;
        background-color: #00a7aa;
        color: #777;
        text-align: left;
        height: 40px;
        line-height: 40px;
        font: "Open Sans" Arial, Helvetica, sans-serif;
        font-weight: normal;
        font-size: 12px;
        border: 1px;
        z-index: 9999;

    }
    .sub_menu
    {
        width: 298px;
        background-color: #fff;
        color: #777;
        text-align: left;
        height: 40px;
        margin-top: 1px;
        font: "Open Sans" Arial, Helvetica, sans-serif;
        font-weight: normal;
        font-size: 12px;
        z-index: 9999;
    }
    .selected_menu
    {
        background-color: #fff;
        z-index: 9999;
    }
   
    .child_menu:hover
    {
        background-color: #fff;
        color: #777;
        -moz-box-shadow: 0px 6px 7px #121012;
        -webkit-box-shadow: 0px 6px 7px #121012;
        box-shadow: 0px 6px 7px #121012;
        z-index: 9999;
    }
</style>

<script>  
<!--  // building select nav for mobile width only -->
$(function(){
	// building select menu
	$('<select />').appendTo('nav');

	// building an option for select menu
	$('<option />', {
		'selected': 'selected',
		'value' : '',
		'text': 'Choose Page...'
	}).appendTo('nav select');

	$('nav ul li a').each(function(){
		var target = $(this);

		$('<option />', {
			'value' : target.attr('href'),
			'text': target.text()
		}).appendTo('nav select');

	});

	// on clicking on link
	$('nav select').on('change',function(){
		window.location = $(this).find('option:selected').val();
	});
});

// show and hide sub menu
$(function(){
	$('nav ul li').hover(
		function () {
			//show its submenu
			$('ul', this).slideDown(150);
		}, 
		function () {
			//hide its submenu
			$('ul', this).slideUp(150);			
		}
	);
});
//end
</script>

<!-- end -->
<!-- Header -->
<header class="header-container">
    <div class="header-top">
      <div class="container">
        <div class="row">
          
          
          <div class="col-lg-12 col-md-7 col-xs-6"> 
            
            <!-- Header Top Links -->
            <div class="toplinks">
                <div class="links">
                 <div class="email"><a href="mailto:deepcutlery1976@gmail.com"><img src="images/email-icon.png"  border="0"> <span>deepcutlery1976@gmail.com</span></a></div>
                 <div class="tel"><img src="images/phone-icon.png"  border="0"> <span>+91-2528-220007 / 222520</span></div>
                 <div class="fb"><a  href="https://www.facebook.com/deepcutlery" target="_blank"><img src="images/fb-icon.png"  border="0"></a></div>
               
                </div>
            </div>
            <!-- End Header Top Links --> 
          </div>
        </div>
      </div>
    </div>
    <div class="header container">
      <div class="row">
        <div class="col-lg-3 col-sm-4 col-md-3"> 
          <!-- Header Logo -->
          <div class="logo"> <a title="Deep Cutlery" href="Index.aspx"><img alt="Deep Cutlery" src="images/logo.png"></a> </div>
          <!-- End Header Logo --> 
        </div>
        <div class="col-lg-9 col-xs-12">
          <!--<img alt="Deep Cutlery" src="images/tagline.png" width="100%" height="auto"> -->
         <div class="toptagline"> Leaders In Stainless Steel Cutlery In India</div>
        </div>
      </div>
    </div>
  </header>
<navheader>
		<div id="fdw">
				<!--nav-->
						<nav>
						<ul>

 							<li>
								   <asp:Menu ID="Menu2" DataSourceID="xmlDataSource" runat="server" DynamicHorizontalOffset="-10"
                            Width="100%" StaticSubMenuIndent="10px" StaticDisplayLevels="1" DynamicVerticalOffset="1"
                             Orientation="Horizontal" ItemWrap="true" StaticEnableDefaultPopOutImage="false"
                            SkipLinkText="" RepeatLayout="Table" style="z-index:99999999;">
                            <DataBindings>
                                <asp:MenuItemBinding DataMember="MenuItem" NavigateUrlField="NavigateUrl" TextField="Text" />
                            </DataBindings>
                            <LevelMenuItemStyles>
                            <asp:MenuItemStyle CssClass="parent_menu" />
                            </LevelMenuItemStyles>
                            <LevelSelectedStyles>
                            <asp:MenuItemStyle CssClass="child_menu" />
                            </LevelSelectedStyles>
                            <DynamicMenuItemStyle CssClass="sub_menu" />
                            <DynamicHoverStyle CssClass="child_menu" />
                            <StaticSelectedStyle CssClass="selected_menu" />
                            <StaticHoverStyle CssClass="parent_menu" />
                         
                        </asp:Menu>
                        <asp:XmlDataSource ID="xmlDataSource" TransformFile="~/DSMenu/TransformXSLT.xsl"
                            XPath="MenuItems/MenuItem" runat="server" EnableCaching="False" />
                        </li>

						</ul>
					</nav>
		</div><!-- end fdw -->
	</navheader>