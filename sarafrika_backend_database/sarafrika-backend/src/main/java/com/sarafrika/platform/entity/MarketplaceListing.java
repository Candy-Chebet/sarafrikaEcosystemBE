package com.sarafrika.platform.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.UUID;

@Getter @Setter
@Entity
@Table(name = "marketplace_listing")
public class MarketplaceListing {
  @Id @GeneratedValue(strategy = GenerationType.UUID)
  private UUID id;
  private String listingType;
  private String title;
  private String sellerName;
  private BigDecimal priceAmount;
  private String currency;
  private String category;
  private Boolean published;
  private OffsetDateTime createdAt;
}
