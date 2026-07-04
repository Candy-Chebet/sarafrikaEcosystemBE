package com.sarafrika.platform.controller;

import com.sarafrika.platform.entity.EventItem;
import com.sarafrika.platform.repository.EventItemRepository;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/events")
@CrossOrigin(origins = "*")
public class EventController {
  private final EventItemRepository repository;
  public EventController(EventItemRepository repository) { this.repository = repository; }
  @GetMapping
  public List<EventItem> events() { return repository.findAll(); }
  @PostMapping
  public EventItem create(@RequestBody EventItem event) { return repository.save(event); }
}
