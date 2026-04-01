package com.example.ratelimiter.filter;

import com.example.ratelimiter.entity.RateLimitRule;
import com.example.ratelimiter.repository.RateLimitRepository;
import com.example.ratelimiter.repository.UserRepository;
import com.example.ratelimiter.service.LogService;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;

@Component
@RequiredArgsConstructor
public class RateLimiterFilter extends OncePerRequestFilter {

    private final UserRepository userRepository;
    private final RateLimitRepository rateLimitRepository;
    private final LogService logService; // Inject LogService for analytics
    
    // In-memory rate limiting stores
    private final ConcurrentHashMap<String, AtomicInteger> requestCounts = new ConcurrentHashMap<>();
    private final ConcurrentHashMap<String, AtomicInteger> ipCounts = new ConcurrentHashMap<>();

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain filterChain) throws ServletException, IOException {
        String apiKey = request.getHeader("X-API-KEY");
        String ipAddress = request.getRemoteAddr();
        String uri = request.getRequestURI();

        // 1. Skip auth endpoints and root dashboard
        if (uri.equals("/") || uri.startsWith("/auth/") || uri.startsWith("/h2-console")) {
            filterChain.doFilter(request, response);
            return;
        }

        // 2. IP-based Basic Limiting (Bonus Feature - max 300 reqs/min per IP globally)
        long currentIpWindow = System.currentTimeMillis() / 60000;
        String ipKey = "ip:" + ipAddress + ":" + currentIpWindow;
        ipCounts.putIfAbsent(ipKey, new AtomicInteger(0));
        
        if (ipCounts.get(ipKey).incrementAndGet() > 300) {
            response.setStatus(HttpStatus.TOO_MANY_REQUESTS.value());
            response.getWriter().write("Global IP Rate Limit Exceeded.");
            return;
        }

        // 3. User API Key Identification
        if (apiKey == null) {
            response.setStatus(HttpStatus.UNAUTHORIZED.value());
            response.getWriter().write("Missing X-API-KEY header");
            return;
        }

        var userOpt = userRepository.findByApiKey(apiKey);
        if (userOpt.isEmpty()) {
            response.setStatus(HttpStatus.UNAUTHORIZED.value());
            response.getWriter().write("Invalid API Key");
            return;
        }

        Long userId = userOpt.get().getId();
        
        // 4. Custom User Limit Rule Evaluation
        RateLimitRule rule = rateLimitRepository.findByUserId(userId).orElseGet(() -> 
            RateLimitRule.builder().limitCount(100).timeWindow(60).build()
        );

        long currentWindow = System.currentTimeMillis() / (rule.getTimeWindow() * 1000);
        String rateKey = "rate_limit:" + userId + ":" + currentWindow;
        
        requestCounts.putIfAbsent(rateKey, new AtomicInteger(0));
        int requestCount = requestCounts.get(rateKey).incrementAndGet();
        
        // Block if limit exceeded
        if (requestCount > rule.getLimitCount()) {
            logService.logRequest(userId, uri, request.getMethod(), HttpStatus.TOO_MANY_REQUESTS.value());
            response.setStatus(HttpStatus.TOO_MANY_REQUESTS.value());
            response.getWriter().write("Custom Rule Rate Limit Exceeded. Try again later.");
            return; 
        }

        // 5. Allow and Async Log
        logService.logRequest(userId, uri, request.getMethod(), HttpStatus.OK.value());
        filterChain.doFilter(request, response);
    }
}
