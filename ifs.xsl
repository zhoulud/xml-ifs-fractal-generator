<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl  ="http://www.w3.org/1999/XSL/Transform"
  xmlns       ="http://www.w3.org/2000/svg"
  xmlns:xlink ="http://www.w3.org/1999/xlink"
  exclude-result-prefixes="xsl">

  <xsl:output method="xml" encoding="UTF-8" indent="yes"/>
  <!-- Des paramètres par défaut-->
  <xsl:param name="shape">triangle</xsl:param>
  <xsl:param name="transformset">sierpinski-triangle</xsl:param>
  <xsl:param name="rank">4</xsl:param>
  <xsl:param name="transformset2"></xsl:param>
  <xsl:param name="rank2">0</xsl:param>
  <xsl:param name="width">500</xsl:param>
  <xsl:param name="height">500</xsl:param>
  <xsl:param name="scale-factor">220</xsl:param>
  <xsl:param name="fill">blue</xsl:param>
  <xsl:param name="stroke">black</xsl:param>
  <xsl:param name="stroke-width">0.5</xsl:param>

  <xsl:template match="/">
    <xsl:variable name="total-rank" select="$rank + $rank2"/>
    <xsl:variable name="shape-d" select="//shape[@id = $shape]/@d"/>
    <xsl:variable name="cx" select="$width  div 2"/>
    <xsl:variable name="cy" select="$height div 2"/>
    <xsl:if test="$shape-d = ''">
      <xsl:message terminate="yes">
        Erreur : aucune forme avec l'id "<xsl:value-of select="$shape"/>".
      </xsl:message>
    </xsl:if>
    <xsl:if test="not(//transformset[@id = $transformset])">
      <xsl:message terminate="yes">
        Erreur : aucun transformset avec l'id "<xsl:value-of select="$transformset"/>".
      </xsl:message>
    </xsl:if>

    <svg>
      <xsl:attribute name="width">
        <xsl:value-of select="$width"/>
      </xsl:attribute>
      <xsl:attribute name="height">
        <xsl:value-of select="$height"/>
      </xsl:attribute>
      <xsl:attribute name="viewBox">
        <xsl:value-of select="concat('0 0 ', $width, ' ', $height)"/>
      </xsl:attribute>
      <rect x="0" y="0">
        <xsl:attribute name="width"><xsl:value-of select="$width"/></xsl:attribute>
        <xsl:attribute name="height"><xsl:value-of select="$height"/></xsl:attribute>
        <xsl:attribute name="fill">white</xsl:attribute>
      </rect>
      <defs>
        <xsl:call-template name="make-level">
          <xsl:with-param name="level" select="0"/>
          <xsl:with-param name="total-rank" select="$total-rank"/>
          <xsl:with-param name="rank1" select="$rank"/>
          <xsl:with-param name="trans1-id" select="$transformset"/>
          <xsl:with-param name="trans2-id" select="$transformset2"/>
          <xsl:with-param name="shape-d" select="$shape-d"/>
        </xsl:call-template>
      </defs>
      <g>
        <xsl:attribute name="transform">
          <xsl:value-of select="concat('translate(', $cx, ',', $cy, ') ', 'scale(', $scale-factor, ',', $scale-factor, ')')"/>
        </xsl:attribute>
        <use>
          <xsl:attribute name="xlink:href">
            <xsl:value-of select="concat('#iter', $total-rank)"/>
          </xsl:attribute>
        </use>
      </g>
    </svg>
  </xsl:template>

  <xsl:template name="make-level">
    <xsl:param name="level"/>
    <xsl:param name="total-rank"/>
    <xsl:param name="rank1"/>
    <xsl:param name="trans1-id"/>
    <xsl:param name="trans2-id"/>
    <xsl:param name="shape-d"/>

    <xsl:variable name="gid" select="concat('iter', $level)"/>
    <xsl:variable name="prev-gid" select="concat('#iter', $level - 1)"/>
    <xsl:variable name="active-trans">
      <xsl:choose>
        <xsl:when test="$trans2-id != '' and $level &gt; $rank1">
          <xsl:value-of select="$trans2-id"/>
        </xsl:when>
        <xsl:otherwise>
          <xsl:value-of select="$trans1-id"/>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:variable>
    <g>
      <xsl:attribute name="id"><xsl:value-of select="$gid"/></xsl:attribute>
      <xsl:choose>
        <xsl:when test="$level = 0">
          <path>
            <xsl:attribute name="d">
              <xsl:value-of select="$shape-d"/>
            </xsl:attribute>
            <xsl:attribute name="fill">
              <xsl:value-of select="$fill"/>
            </xsl:attribute>
            <xsl:attribute name="stroke">
              <xsl:value-of select="$stroke"/>
            </xsl:attribute>
            <xsl:attribute name="stroke-width">
              <xsl:value-of select="$stroke-width"/>
            </xsl:attribute>
            <xsl:attribute name="vector-effect">non-scaling-stroke</xsl:attribute>
          </path>
        </xsl:when>

        <xsl:otherwise>
          <xsl:for-each select="//transformset[@id = $active-trans]/transform">
            <use>
              <xsl:attribute name="xlink:href">
                <xsl:value-of select="$prev-gid"/>
              </xsl:attribute>
              <xsl:variable name="transtr">
                <xsl:call-template name="transform-to-svg-string"/>
              </xsl:variable>
              <xsl:if test="normalize-space($transtr) != ''">
                <xsl:attribute name="transform">
                  <xsl:value-of select="normalize-space($transtr)"/>
                </xsl:attribute>
              </xsl:if>
            </use>
          </xsl:for-each>
        </xsl:otherwise>
      </xsl:choose>
    </g>
    <xsl:if test="$level &lt; $total-rank">
      <xsl:call-template name="make-level">
        <xsl:with-param name="level"      select="$level + 1"/>
        <xsl:with-param name="total-rank" select="$total-rank"/>
        <xsl:with-param name="rank1"      select="$rank1"/>
        <xsl:with-param name="trans1-id"     select="$trans1-id"/>
        <xsl:with-param name="trans2-id"     select="$trans2-id"/>
        <xsl:with-param name="shape-d"    select="$shape-d"/>
      </xsl:call-template>
    </xsl:if>
  </xsl:template>

  <xsl:template name="transform-to-svg-string">
    <xsl:for-each select="*">
      <xsl:choose>
        <xsl:when test="self::compose">
          <xsl:for-each select="*">
            <xsl:call-template name="to-svg-string"/>
            <xsl:if test="position() != last()">
              <xsl:text> </xsl:text>
            </xsl:if>
          </xsl:for-each>
        </xsl:when>
        <xsl:otherwise>
          <xsl:call-template name="to-svg-string"/>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:for-each>
  </xsl:template>

  <xsl:template name="to-svg-string">
    <xsl:choose>
      <xsl:when test="self::identity">
      </xsl:when>
      <xsl:when test="self::translate">
        <xsl:value-of select="concat('translate(', @tx, ',', @ty, ')')"/>
      </xsl:when>
      <xsl:when test="self::scale">
        <xsl:value-of select="concat('scale(', @sx, ',', @sy, ')')"/>
      </xsl:when>
      <xsl:when test="self::rotate">
        <xsl:variable name="rcx">
          <xsl:choose>
            <xsl:when test="@cx"><xsl:value-of select="@cx"/></xsl:when>
            <xsl:otherwise>0</xsl:otherwise>
          </xsl:choose>
        </xsl:variable>
        <xsl:variable name="rcy">
          <xsl:choose>
            <xsl:when test="@cy"><xsl:value-of select="@cy"/></xsl:when>
            <xsl:otherwise>0</xsl:otherwise>
          </xsl:choose>
        </xsl:variable>
        <xsl:value-of select="concat('rotate(', @angle, ',', $rcx, ',', $rcy, ')')"/>
      </xsl:when>
      <xsl:when test="self::matrix">
        <xsl:value-of select="concat('matrix(', @a, ',', @b, ',', @c, ',', @d, ',', @e, ',', @f, ')')"/>
      </xsl:when>
    </xsl:choose>
  </xsl:template>
</xsl:stylesheet>
