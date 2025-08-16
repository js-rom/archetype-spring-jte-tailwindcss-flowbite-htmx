package com.jsrom.modern_spring_fullstack_archetype;

import java.time.LocalTime;

import org.springframework.stereotype.Service;

@Service
public class HomeService {

    public String getCurrentTime() {
        return LocalTime.now().toString();
    }
}
