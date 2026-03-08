package dev.sgwrth.xslt.model;

import java.util.List;

import tools.jackson.dataformat.xml.annotation.JacksonXmlElementWrapper;
import tools.jackson.dataformat.xml.annotation.JacksonXmlProperty;
import tools.jackson.dataformat.xml.annotation.JacksonXmlRootElement;

@JacksonXmlRootElement(localName = "Beatles")
public class BeatlesResponse {
    
    @JacksonXmlElementWrapper(useWrapping = false)
    @JacksonXmlProperty(localName = "Beatle")
    private List<Beatle> beatles;

    public BeatlesResponse() {};

    public BeatlesResponse(List<Beatle> beatles) {
        this.beatles = beatles;
    }

    public List<Beatle> getBeatles() {
        return this.beatles;
    }

    public void setBeatles(List<Beatle> beatles) {
        this.beatles = beatles;
    }
}
