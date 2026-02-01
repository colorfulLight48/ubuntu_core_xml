<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:template match="/">
        <html>
        <body style="font-family: 'Ubuntu', sans-serif; padding: 30px; line-height: 1.5;">
            <h1 style="color: #E95420;">Ubuntu Core Image Builder</h1>
            
            <div id="xmlData" style="background: #f4f4f4; padding: 20px; border-radius: 10px; border-left: 5px solid #E95420;">
                <h2>Model: <xsl:value-of select="node/model_details/model"/></h2>
                <p><strong>Architecture: </strong> <xsl:value-of select="node/model_details/architecture"/></p>
                <p><strong>Grade: </strong> <xsl:value-of select="node/model_details/grade"/></p>
                
                <h3>Snaps Included:</h3>
                <ul>
                    <xsl:for-each select="node/snaps/snap">
                        <li>
                            <strong><xsl:value-of select="@name"/></strong> 
                         of type "<xsl:value-of select="@type"/>" | Channel: <xsl:value-of select="@channel"/>
                        </li>
                    </xsl:for-each>
                </ul>
                
                <button onclick="generateJSON()" style="background: #E95420; color: white; border: none; padding: 10px 20px; border-radius: 4px; cursor: pointer; font-weight: bold;">
                    Download model.json
                </button>
            </div>

            <script>
                function generateJSON() {
                    // Extract data from the XML structure for Ubuntu-Image format
                    const jsonOutput = {
                        "type": "model",
                        "series": "<xsl:value-of select='node/model_details/series'/>",
                        "model": "<xsl:value-of select='node/model_details/model'/>",
                        "architecture": "<xsl:value-of select='node/model_details/architecture'/>",
                        "authority-id": "<xsl:value-of select='node/model_details/authority-id'/>",
                        "brand-id": "<xsl:value-of select='node/model_details/brand-id'/>",
                        "timestamp": "<xsl:value-of select='node/timestamp'/>",
                        "base": "<xsl:value-of select='node/model_details/base'/>",
                        "grade": "<xsl:value-of select='node/model_details/grade'/>",
                        "snaps": [
                            <xsl:for-each select="node/snaps/snap">
                            {
                                "name": "<xsl:value-of select='@name'/>",
                                "type": "<xsl:value-of select='@type'/>",
                                "id": "<xsl:value-of select='@id'/>",
                                "default-channel": "<xsl:value-of select='@channel'/>"
                            }<xsl:if test="position() != last()">,</xsl:if>
                            </xsl:for-each>
                        ]
                    };

                    // Create file download
                    const blob = new Blob([JSON.stringify(jsonOutput, null, 4)], {type: 'application/json'});
                    const url = window.URL.createObjectURL(blob);
                    const a = document.createElement('a');
                    a.href = url;
                    a.download = 'model.json';
                    a.click();
                }
            </script>
        </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
