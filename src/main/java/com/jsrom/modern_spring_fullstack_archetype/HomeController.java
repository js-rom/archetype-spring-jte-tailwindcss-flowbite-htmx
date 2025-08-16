package com.jsrom.modern_spring_fullstack_archetype;

import java.time.LocalDate;
import java.time.LocalTime;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    @Autowired
    HomeService homeService;

    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("homeService", homeService);
        return "index";
    }

    @GetMapping("/current-time")
    public String currentTime(Model model) {
        model.addAttribute("homeService", homeService);
        return "current-time";
    }
}
