package com.example.ratelimiter.service;

import com.example.ratelimiter.entity.RequestLog;
import com.example.ratelimiter.repository.RequestLogRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;

@Service
@RequiredArgsConstructor
public class LogService {

    private final RequestLogRepository requestLogRepository;

    @Async
    public void logRequest(Long userId, String endpoint, String method, int status) {
        RequestLog log = RequestLog.builder()
                .userId(userId)
                .endpoint(endpoint)
                .method(method)
                .status(status)
                .timestamp(LocalDateTime.now())
                .build();
        requestLogRepository.save(log);
    }
}
