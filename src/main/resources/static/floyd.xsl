<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="html" encoding="UTF-8" /> 

<xsl:template match="/">
	<table>
		<thead>
			<th>Name</th>	
			<th>Year</th>
		</thead>
		<tbody>
			<xsl:apply-templates select="PinkFloyd" />
		</tbody>
	</table>
</xsl:template>

<xsl:template match="PinkFloyd">
    <div>
        <xsl:for-each select="Album">
        	<tr>
        		<td>
					<div><xsl:value-of select="title" /></div>
				</td>
				<td>
					<div><xsl:value-of select="yearOfRelease" /></div>
				</td>
			</tr>
        </xsl:for-each>
    </div>
</xsl:template>

</xsl:stylesheet>