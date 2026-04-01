package com.example.ratelimiter.dto;

import lombok.Data;

@Data
public class RateLimitDTO {
    private int limitCount;
    private int timeWindow;
}
