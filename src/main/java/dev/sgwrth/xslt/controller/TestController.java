package dev.sgwrth.xslt.controller;

import java.util.ArrayList;
import java.util.List;

import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import dev.sgwrth.xslt.model.Beatle;
import tools.jackson.dataformat.xml.XmlMapper;

@RestController
@RequestMapping("test")
public class TestController {
    
    @GetMapping(value = "fabfour", produces = MediaType.APPLICATION_XML_VALUE)
    private String getFabFour() {
        final var names = List.of("John", "Paul", "George", "Ringo");
        final var fabFour = new ArrayList<Beatle>();
        names.forEach(name -> fabFour.add(new Beatle(name)));
        final var xmlMapper = new XmlMapper();
        final var stringBuilder = new StringBuilder();
        fabFour.forEach(beatle -> stringBuilder.append(xmlMapper.writeValueAsString(beatle)));
        return stringBuilder.toString();
    }
}
