

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <!-- Plantilla principal del catálogo -->
  <xsl:template match="/catalogo">
    <div class="catalogo">

      <h2 class="categoria-titulo">Puertas</h2>
      <div class="productos">
        <xsl:apply-templates select="producto[@categoria='Puertas']"/>
      </div>

      <h2 class="categoria-titulo">Ventanas</h2>
      <div class="productos">
        <xsl:apply-templates select="producto[@categoria='Ventanas']"/>
      </div>

      <h2 class="categoria-titulo">Persianas</h2>
      <div class="productos">
        <xsl:apply-templates select="producto[@categoria='Persianas']"/>
      </div>

      <h2 class="categoria-titulo">Gabinetes</h2>
      <div class="productos">
        <xsl:apply-templates select="producto[@categoria='Gabinetes']"/>
      </div>

    </div>
  </xsl:template>

  <!-- Plantilla para mostrar cada producto -->
  <xsl:template match="producto">

    <article class="tarjeta">

      <h3>
        <xsl:value-of select="nombre"/>
      </h3>

      <!-- Imagen correspondiente a cada producto -->
      <img
        alt="{nombre}"
        loading="lazy"
        style="width:100%; height:220px; object-fit:contain; border-radius:12px;">

        <xsl:attribute name="src">
          <xsl:choose>

            <!-- Puertas -->
            <xsl:when test="@id='P001'">imagenes/puertas blanca.webp</xsl:when>
            <xsl:when test="@id='P002'">imagenes/puerta caoba.webp</xsl:when>
            <xsl:when test="@id='P003'">imagenes/puerta roble brasileño.webp</xsl:when>

            <!-- Ventanas -->
            <xsl:when test="@id='V001'">imagenes/ventana tradicional.webp</xsl:when>
            <xsl:when test="@id='V002'">imagenes/ventana p65.webp</xsl:when>
            <xsl:when test="@id='V003'">imagenes/ventanas p95.webp</xsl:when>

            <!-- Persianas -->
            <xsl:when test="@id='S001'">imagenes/persiana aluminio.jpeg</xsl:when>

            <!-- Gabinetes -->
            <xsl:when test="@id='G001'">imagenes/gabinete blanco.jpeg</xsl:when>
            <xsl:when test="@id='G002'">imagenes/gabinete caoba.jpeg</xsl:when>
            <xsl:when test="@id='G003'">imagenes/pantry blanco.jpeg</xsl:when>
            <xsl:when test="@id='G004'">imagenes/pantry caoba.jpeg</xsl:when>
            <xsl:when test="@id='G005'">imagenes/mueble baño.jpeg</xsl:when>

          </xsl:choose>
        </xsl:attribute>
      </img>

      <p class="material">
        <xsl:value-of select="material"/>
      </p>

      <p class="precio">
        RD$ <xsl:value-of select="format-number(precio, '#,###')"/>
        <span class="unidad-precio">
          (<xsl:value-of select="precio/@unidad"/>)
        </span>
      </p>

      <p class="descripcion">
        <xsl:value-of select="descripcion"/>
      </p>

      <p class="medidas-titulo">
        Medidas disponibles (<xsl:value-of select="medidas/@unidad"/>):
      </p>

      <ul class="medidas">
        <xsl:for-each select="medidas/medida">
          <li>
            <xsl:value-of select="."/>
          </li>
        </xsl:for-each>
      </ul>

      <p class="nota">
        <xsl:value-of select="nota"/>
      </p>

    </article>

  </xsl:template>

</xsl:stylesheet>
