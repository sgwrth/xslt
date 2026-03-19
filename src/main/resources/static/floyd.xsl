<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="html" encoding="UTF-8" /> 

<xsl:template match="/">
	<xsl:if test="count(PinkFloyd/Album) &gt;= 4">
		<table>
			<thead class="bg-grey">
				<th>Index</th>
				<th>Name</th>	
				<th>Year</th>
			</thead>
			<tbody>
				<xsl:apply-templates select="PinkFloyd" />
			</tbody>
		</table>
	</xsl:if>
</xsl:template>

<xsl:template name="title">
	<xsl:param name="delimiter" />
	<xsl:value-of select="$delimiter" />
	<xsl:value-of select="title" />
	<xsl:value-of select="$delimiter" />
</xsl:template>

<xsl:template match="PinkFloyd">
	<xsl:param name="bglightgrey" select="'bg-light-grey'" />
    <div>
		<xsl:for-each select="Album">
			<xsl:sort select="yearOfRelease" />
			<tr>
				<xsl:choose>
					<xsl:when test="position() mod 2 = 0">
						<td class="{$bglightgrey}">
							<xsl:value-of select="position()" />
						</td>
						<td class="{$bglightgrey}">
							<div>
								<xsl:choose>
									<xsl:when test="yearOfRelease mod 2 = 0">
										<xsl:call-template name="title">
											<xsl:with-param name="delimiter" select="'`'" />
										</xsl:call-template>
									</xsl:when>
									<xsl:otherwise>
										<xsl:call-template name="title">
											<xsl:with-param name="delimiter" select="'*'" />
										</xsl:call-template>
									</xsl:otherwise>
								</xsl:choose>
							</div>
						</td>
						<td class="{$bglightgrey}">
							<div><xsl:value-of select="yearOfRelease" /></div>
						</td>
					</xsl:when>
					<xsl:otherwise>
						<td>
							<xsl:value-of select="position()" />
						</td>
						<td>
							<div>
								<xsl:call-template name="title">
									<xsl:with-param name="delimiter" select="'^'" />
								</xsl:call-template>
							</div>
						</td>
						<td>
							<div>
								<xsl:value-of select="yearOfRelease" />
							</div>
						</td>
					</xsl:otherwise>
				</xsl:choose>
			</tr>
		</xsl:for-each>
    </div>
</xsl:template>

</xsl:stylesheet>