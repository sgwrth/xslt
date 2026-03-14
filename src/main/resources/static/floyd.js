import { getTransformedXml } from './transform.js';

const floydDiv = document.getElementById('floyd');
floydDiv.appendChild(await getTransformedXml('/floyd', '/floyd.xsl'));