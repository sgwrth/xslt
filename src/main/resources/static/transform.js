const baseUrl = "http://localhost:8080";
const xmlMimeType = "application/xml";

const xmlStringToDoc = (xmlString) => {
    return new DOMParser().parseFromString(xmlString, xmlMimeType);
};

const fetchXmlData = async (path) => {
    const response = await fetch(baseUrl + path);
    return await response.text();
};

const fetchStylesheet = async (pathToXslFile) => {
    const response = await fetch(baseUrl + pathToXslFile);
    return await response.text();
};
 
export async function getTransformedXml(pathToXmlData, pathToStylesheet) {
    const stylesheetString = await fetchStylesheet(pathToStylesheet);
    const stylesheetDoc = xmlStringToDoc(stylesheetString);
    const processor = new XSLTProcessor();
    processor.importStylesheet(stylesheetDoc);
    const xmlString = await fetchXmlData(pathToXmlData);
    const xmlDoc = xmlStringToDoc(xmlString);
    return processor.transformToFragment(xmlDoc, document);
}
