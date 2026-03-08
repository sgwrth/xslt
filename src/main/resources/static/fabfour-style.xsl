<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="html" encoding="UTF-8" />

<xsl:template match="Beatles">
    <div>
        <xsl:for-each select="Beatle">
        <div>Name: <xsl:value-of select="name" /></div>
        <div>Instrument: <xsl:value-of select="instrument" /></div>
        <hr />
        </xsl:for-each>
    </div>
</xsl:template>

</xsl:stylesheet>