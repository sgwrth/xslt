<?xml version="1.0"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:key name="departments" match="employee" use="department" />

<xsl:template match="employees">
    <html>
    <body>

    <xsl:for-each select="//employee[generate-id(.)=generate-id(key('departments', department)[1])]">
        <p>
            <xsl:value-of select="lastname" />, <xsl:value-of select="firstname" />
        </p>
    </xsl:for-each>

    </body>
    </html>
</xsl:template>

</xsl:stylesheet>