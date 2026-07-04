package com.sarafrika.platform.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.UUID;

@Getter @Setter
@Entity
@Table(name = "event_item")
public class EventItem {
  @Id @GeneratedValue(strategy = GenerationType.UUID)
  private UUID id;
  private String title;
  private String venue;
  private String city;
  private OffsetDateTime startsAt;
  private BigDecimal ticketPrice;
  private String currency;
  private String organizer;
  private OffsetDateTime createdAt;
}
