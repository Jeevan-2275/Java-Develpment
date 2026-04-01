package com.example.ratelimiter.repository;

import com.example.ratelimiter.entity.RateLimitRule;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface RateLimitRepository extends JpaRepository<RateLimitRule, Long> {
    Optional<RateLimitRule> findByUserId(Long userId);
}
