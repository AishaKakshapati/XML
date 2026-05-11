<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:key name="category-group" match="product[quantity &gt;= 10]" use="category"/>

  <xsl:output method="xml" indent="yes"/>

  <xsl:template match="/products">
    <catalog>
      <!-- Loop through unique categories -->
      <xsl:for-each select="product[quantity &gt;= 10 and generate-id() = generate-id(key('category-group', category)[1])]">
        <category name="{category}">
          <!-- Get all products in this category -->
          <xsl:for-each select="key('category-group', category)">
            <!-- Sort products by price descending -->
            <xsl:sort select="price" data-type="number" order="descending"/>
            <product productname="{productname}">
              <category><xsl:value-of select="category"/></category>
              <price><xsl:value-of select="price"/></price>
              <quantity><xsl:value-of select="quantity"/></quantity>
              <total-price>
                <xsl:value-of select="number(price) * number(quantity)"/>
              </total-price>
            </product>
          </xsl:for-each>
        </category>
      </xsl:for-each>
    </catalog>
  </xsl:template>

</xsl:stylesheet>