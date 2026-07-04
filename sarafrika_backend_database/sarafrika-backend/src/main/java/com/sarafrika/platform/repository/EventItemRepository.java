package com.sarafrika.platform.repository;

import com.sarafrika.platform.entity.EventItem;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.UUID;

public interface EventItemRepository extends JpaRepository<EventItem, UUID> {}
