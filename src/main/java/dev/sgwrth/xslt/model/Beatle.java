package dev.sgwrth.xslt.model;

import com.fasterxml.jackson.annotation.JsonRootName;

@JsonRootName(value = "Beatle")
public record Beatle(String name, String instrument) {}
