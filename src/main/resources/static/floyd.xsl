<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="html" encoding="UTF-8" /> 

<xsl:template match="PinkFloyd">
    <div>
        <xsl:for-each select="Album">
        <div>Name: <xsl:value-of select="title" /></div>
        <div>Instrument: <xsl:value-of select="yearOfRelease" /></div>
        <hr />
        </xsl:for-each>
    </div>
</xsl:template>

</xsl:stylesheet>