<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" indent="yes"/>

  <xsl:template match="/">
    <html>
      <head>
        <title>XML to CSS</title>
        <style>
          body { font-family: Arial; text-align: center; }
          .header {
            background-color: green;
            color: white;
            font-size: 24px;
            font-weight: bold;
            padding: 10px;
          }
          .section {
            margin: 20px auto;
            width: 60%;
            background-color: #f9f9f9;
            padding: 10px;
            border: 1px solid #ddd;
          }
          .section-title {
            font-weight: bold;
            font-size: 18px;
            color: green;
          }
          .item {
            display: block;
          }
        </style>
      </head>
      <body>
        <div class="header">Hello Everyone! Welcome to XML to CSS</div>

        <xsl:for-each select="topics/section">
          <div class="section">
            <div class="section-title">
              <xsl:value-of select="@name"/>
            </div>
            <xsl:for-each select="item">
              <span class="item">
                <xsl:attribute name="style">
                  <xsl:if test="@color">color:<xsl:value-of select="@color"/>;</xsl:if>
                </xsl:attribute>
                <xsl:value-of select="."/>
              </span>
            </xsl:for-each>
          </div>
        </xsl:for-each>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>