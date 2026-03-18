package dev.sgwrth.xslt.controller;

import java.util.ArrayList;
import java.util.stream.Collectors;

import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import dev.sgwrth.xslt.model.PinkFloydAlbum;
import dev.sgwrth.xslt.model.PinkFloydAlbumResponse;

@RestController
@RequestMapping("/")
public class PinkFloydController {
    
    @GetMapping(value = "floyd", produces = MediaType.APPLICATION_XML_VALUE)
    private PinkFloydAlbumResponse getAlbums() {
        final var albums = new ArrayList<PinkFloydAlbum>();
        albums.add(new PinkFloydAlbum("The Division Bell", 1994));
        albums.add(new PinkFloydAlbum("Wish You Were Here", 1975));
        albums.add(new PinkFloydAlbum("Obscured By Clouds", 1972));
        albums.add(new PinkFloydAlbum("A Momentary Lapse Of Reason", 1987));
        albums.add(new PinkFloydAlbum("The Wall", 1979));
        albums.add(new PinkFloydAlbum("Atom Heart Mother", 1970));
        albums.add(new PinkFloydAlbum("Ummagumma", 1969));
        return new PinkFloydAlbumResponse(albums.stream()
            .sorted((a, b) -> a.yearOfRelease() - b.yearOfRelease())
            .collect(Collectors.toList()));
    }
}
