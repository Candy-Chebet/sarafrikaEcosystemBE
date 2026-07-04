package com.sarafrika.platform.controller;

import com.sarafrika.platform.entity.ProductApp;
import com.sarafrika.platform.repository.ProductAppRepository;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/products")
@CrossOrigin(origins = "*")
public class ProductController {
  private final ProductAppRepository repository;
  public ProductController(ProductAppRepository repository) { this.repository = repository; }
  @GetMapping
  public List<ProductApp> all() { return repository.findAll(); }
  @GetMapping("/{slug}")
  public ProductApp bySlug(@PathVariable String slug) {
    return repository.findBySlug(slug).orElseThrow(() -> new IllegalArgumentException("Product not found: " + slug));
  }
}
