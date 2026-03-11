const baseUrl = "http://localhost:8080";
const xmlMimeType = "application/xml";
const fabFourDiv = document.getElementById("beatles");

const xmlStringToDoc = (xmlString) => {
    return new DOMParser().parseFromString(xmlString, xmlMimeType);
};

const fetchFabFour = async () => {
    const response = await fetch(`${baseUrl}/beatles`);
    return await response.text();
};

const fetchStylesheet = async () => {
    const response = await fetch(`${baseUrl}/beatles.xsl`);
    return await response.text();
};

const parseFabFourXml = async () => {
    const fabFourXmlString = await fetchFabFour();
    const fabFourXmlDoc = xmlStringToDoc(fabFourXmlString);
    const fabFourStylesheetXmlString = await fetchStylesheet();
    const fabFourStylesheetXmlDoc = xmlStringToDoc(fabFourStylesheetXmlString);
    const processor = new XSLTProcessor();
    processor.importStylesheet(fabFourStylesheetXmlDoc);
    const transformedFabFourXml = processor.transformToFragment(fabFourXmlDoc, document);
    fabFourDiv.appendChild(transformedFabFourXml);
};