package com.example.ratelimiter.controller;

import com.example.ratelimiter.entity.RequestLog;
import com.example.ratelimiter.repository.RequestLogRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/analytics")
@RequiredArgsConstructor
public class AnalyticsController {

    private final RequestLogRepository requestLogRepository;

    @GetMapping("/logs")
    public ResponseEntity<List<RequestLog>> getAllLogs() {
        return ResponseEntity.ok(requestLogRepository.findAll());
    }
    
    @GetMapping("/summary")
    public ResponseEntity<String> getSummary() {
        long totalRequests = requestLogRepository.count();
        return ResponseEntity.ok("Total Requests Processed: " + totalRequests);
    }
}
