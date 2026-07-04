package com.sarafrika.platform.repository;

import com.sarafrika.platform.entity.MarketplaceListing;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.UUID;

public interface MarketplaceListingRepository extends JpaRepository<MarketplaceListing, UUID> {}
