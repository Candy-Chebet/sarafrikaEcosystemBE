package com.sarafrika.platform.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import java.time.OffsetDateTime;
import java.util.UUID;

@Getter @Setter
@Entity
@Table(name = "product_app")
public class ProductApp {
  @Id @GeneratedValue(strategy = GenerationType.UUID)
  private UUID id;
  private String slug;
  private String name;
  private String category;
  private String status;
  @Column(columnDefinition = "TEXT")
  private String summary;
  private String accentColor;
  private OffsetDateTime createdAt;
}
