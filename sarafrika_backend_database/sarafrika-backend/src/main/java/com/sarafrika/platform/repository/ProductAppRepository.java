package com.sarafrika.platform.repository;

import com.sarafrika.platform.entity.ProductApp;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;
import java.util.UUID;

public interface ProductAppRepository extends JpaRepository<ProductApp, UUID> {
  Optional<ProductApp> findBySlug(String slug);
}
