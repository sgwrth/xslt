import { getTransformedXml } from './transform.js';

const beatlesDiv = document.getElementById('beatles');
beatlesDiv.appendChild(await getTransformedXml('/beatles', '/beatles.xsl'));