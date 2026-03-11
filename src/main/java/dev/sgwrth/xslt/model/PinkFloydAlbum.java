package dev.sgwrth.xslt.model;

import com.fasterxml.jackson.annotation.JsonRootName;

@JsonRootName(value = "Album")
public record PinkFloydAlbum(String title, Integer yearOfRelease) {}
