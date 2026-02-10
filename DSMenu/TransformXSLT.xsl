<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="xml" indent="yes" encoding="utf-8"/>
  <!-- Find the root node called Menus 
       and call MenuListing for its children -->
  <xsl:template match="/Menus">
    <MenuItems>
      <xsl:call-template name="MenuListing" />
    </MenuItems>
  </xsl:template>

  <!-- Allow for recusive child node processing -->
  <xsl:template name="MenuListing">
    <xsl:apply-templates select="Menu" />
  </xsl:template>

  <xsl:template match="Menu">
    <MenuItem>
      <!-- Convert Menu child elements to MenuItem attributes -->
      <xsl:attribute name="Text">
        <xsl:value-of select="CategoryName"/>
      </xsl:attribute>
      <xsl:attribute name="ToolTip">
        <xsl:value-of select="CategoryName"/>
      </xsl:attribute>
      <xsl:if test="CategoryLevel > 0">
        <xsl:attribute name="NavigateUrl">
          <xsl:value-of select="Url"/>
          <xsl:text>?CID=</xsl:text>
          <xsl:value-of select="ECategoryId"/>
          <xsl:text>&amp;CType=</xsl:text>
          <xsl:value-of select="CategoryType"/>
          <xsl:text>&amp;SEOType=</xsl:text>
          <xsl:value-of select="SEOType"/>
        </xsl:attribute>
      </xsl:if>
      <xsl:if test="CategoryLevel = 0">
        <xsl:attribute name="NavigateUrl">
          <xsl:value-of select="Url"/>
          <xsl:text>?CID=</xsl:text>
          <xsl:value-of select="ECategoryId"/>
          <xsl:text>&amp;CType=</xsl:text>
          <xsl:value-of select="CategoryType"/>
          <xsl:text>&amp;SEOType=</xsl:text>
          <xsl:value-of select="SEOType"/>
        </xsl:attribute>
      </xsl:if>
      <!-- Call MenuListing if there are child Menu nodes -->
      <xsl:if test="count(Menu) > 0">
        <xsl:call-template name="MenuListing" />
      </xsl:if>
    </MenuItem>
  </xsl:template>
</xsl:stylesheet>
