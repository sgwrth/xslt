<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="html" encoding="UTF-8" /> 

<xsl:template match="/">
	<xsl:if test="count(PinkFloyd/Album) &gt;= 4">
		<table>
			<thead class="bg-grey">
				<th>Name</th>	
				<th>Year</th>
			</thead>
			<tbody>
				<xsl:apply-templates select="PinkFloyd" />
			</tbody>
		</table>
	</xsl:if>
</xsl:template>

<xsl:template match="PinkFloyd">
    <div>
		<xsl:for-each select="Album">
			<tr>
				<xsl:choose>
					<xsl:when test="position() mod 2 = 0">
						<td class="bg-light-grey">
							<div><xsl:value-of select="title" /></div>
						</td>
						<td class="bg-light-grey">
							<div><xsl:value-of select="yearOfRelease" /></div>
						</td>
					</xsl:when>
					<xsl:otherwise>
						<td>
							<div><xsl:value-of select="title" /></div>
						</td>
						<td>
							<div><xsl:value-of select="yearOfRelease" /></div>
						</td>
					</xsl:otherwise>
				</xsl:choose>
			</tr>
		</xsl:for-each>
    </div>
</xsl:template>

</xsl:stylesheet>