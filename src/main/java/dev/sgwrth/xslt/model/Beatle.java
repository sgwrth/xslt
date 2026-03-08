package dev.sgwrth.xslt.model;

import tools.jackson.dataformat.xml.annotation.JacksonXmlRootElement;

@JacksonXmlRootElement(localName = "Beatle")
public record Beatle(String name, String instrument) {}
