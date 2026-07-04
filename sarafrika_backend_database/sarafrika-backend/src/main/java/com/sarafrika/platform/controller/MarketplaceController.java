package com.sarafrika.platform.controller;

import com.sarafrika.platform.entity.MarketplaceListing;
import com.sarafrika.platform.repository.MarketplaceListingRepository;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/marketplace")
@CrossOrigin(origins = "*")
public class MarketplaceController {
  private final MarketplaceListingRepository repository;
  public MarketplaceController(MarketplaceListingRepository repository) { this.repository = repository; }
  @GetMapping("/listings")
  public List<MarketplaceListing> listings() { return repository.findAll(); }
  @PostMapping("/listings")
  public MarketplaceListing create(@RequestBody MarketplaceListing listing) { return repository.save(listing); }
}
