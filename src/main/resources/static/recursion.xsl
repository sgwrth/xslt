<?xml version="1.0"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:variable name="number" select="42" />

<xsl:template match="/">
    <html>
    <body>
        <xsl:apply-templates />
    </body>
    </html>
</xsl:template>

<xsl:template match="page">
    <xsl:apply-templates />
</xsl:template>

<xsl:template match="header">
    <h1>
        <xsl:value-of select="." />
    </h1>
    <p>
        <xsl:call-template name="countdown">
            <xsl:with-param name="n" select="$number" />
        </xsl:call-template>
    </p>
</xsl:template>

<xsl:template name="countdown">
    <xsl:param name="n" />

    <xsl:if test="$n &gt; 0">
        <p>
            <xsl:value-of select="$n" />
        </p>

        <xsl:call-template name="countdown">
            <xsl:with-param name="n" select="$n - 3" />
        </xsl:call-template>
    </xsl:if>
</xsl:template>

</xsl:stylesheet>