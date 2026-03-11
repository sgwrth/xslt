package dev.sgwrth.xslt.controller;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import dev.sgwrth.xslt.model.Beatle;
import dev.sgwrth.xslt.model.BeatlesResponse;

@RestController
@RequestMapping("/")
public class BeatlesController {

    @GetMapping(value = "beatles", produces = MediaType.APPLICATION_XML_VALUE)
    private BeatlesResponse getFabFour() {
        final var names = List.of("John", "Paul", "George", "Ringo");
        final var instruments = List.of("Guitar", "Bass", "Guitar", "Drums");
        final var namesAndInstruments = new ArrayList<HashMap<String, String>>();

        for (int i = 0; i < names.size(); i++) {
            final var nameAndInstrument = new HashMap<String, String>();
            nameAndInstrument.put("name", names.get(i));
            nameAndInstrument.put("instrument", instruments.get(i));
            namesAndInstruments.add(nameAndInstrument);
        }

        final var beatles = namesAndInstruments.stream()
            .map(beatle -> new Beatle(beatle.get("name"), beatle.get("instrument")))
            .toList();
        return new BeatlesResponse(beatles);
    }
}
