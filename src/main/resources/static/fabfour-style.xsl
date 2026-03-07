<?xml version="1.0" encoding="utf-8"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="page">

<html>
<body>
<h1><xsl:value-of select="header" /></h1>
<xsl:for-each select="list/item">
<div>Number: <xsl:value-of select="number" /></div>
<div>Name: <xsl:value-of select="name" /></div>
<div>Note: <xsl:value-of select="note" /></div>
<hr />
</xsl:for-each>
</body>

<script>
console.log("hello world");
</script>
</html>

</xsl:template>

</xsl:stylesheet>