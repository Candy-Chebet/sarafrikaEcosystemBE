package com.sarafrika.platform.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import java.util.Map;

@RestController
public class HealthController {
  @GetMapping("/api")
  public Map<String, String> api() {
    return Map.of("name", "Sarafrika Platform API", "status", "running");
  }
}
