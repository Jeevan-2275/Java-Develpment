package com.example.ratelimiter.controller;

import com.example.ratelimiter.dto.RateLimitDTO;
import com.example.ratelimiter.entity.RateLimitRule;
import com.example.ratelimiter.repository.RateLimitRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Optional;

@RestController
@RequestMapping("/rate-limit")
@RequiredArgsConstructor
public class RateLimitController {

    private final RateLimitRepository rateLimitRepository;

    @PostMapping("/{userId}")
    public ResponseEntity<RateLimitRule> createOrUpdateRule(@PathVariable Long userId, @RequestBody RateLimitDTO dto) {
        Optional<RateLimitRule> existingRule = rateLimitRepository.findByUserId(userId);
        
        RateLimitRule rule = existingRule.map(r -> {
            r.setLimitCount(dto.getLimitCount());
            r.setTimeWindow(dto.getTimeWindow());
            return r;
        }).orElseGet(() -> RateLimitRule.builder()
                .userId(userId)
                .limitCount(dto.getLimitCount())
                .timeWindow(dto.getTimeWindow())
                .build());
                
        return ResponseEntity.ok(rateLimitRepository.save(rule));
    }

    @GetMapping("/{userId}")
    public ResponseEntity<RateLimitRule> getRule(@PathVariable Long userId) {
        return rateLimitRepository.findByUserId(userId)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }
}
