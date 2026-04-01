package com.example.ratelimiter.controller;

import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HomeController {

    @GetMapping(value = "/", produces = MediaType.TEXT_HTML_VALUE)
    public ResponseEntity<String> home() {
        String html = """
            <!DOCTYPE html>
            <html lang="en">
            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Growwise API Gateway</title>
                <style>
                    body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #0d1117; color: #c9d1d9; display: flex; align-items: center; justify-content: center; height: 100vh; margin: 0; }
                    .card { background-color: #161b22; border: 1px solid #30363d; border-radius: 12px; padding: 40px; max-width: 500px; text-align: center; box-shadow: 0 8px 24px rgba(0,0,0,0.5); }
                    h1 { color: #58a6ff; margin-bottom: 10px; }
                    p { color: #8b949e; line-height: 1.6; }
                    .badge { background: #238636; color: #ffffff; padding: 4px 10px; border-radius: 20px; font-size: 0.8em; font-weight: bold; }
                    .endpoints { margin-top: 20px; text-align: left; background: #0d1117; padding: 15px; border-radius: 8px; border: 1px solid #30363d; }
                    .endpoints code { color: #ff7b72; font-family: monospace; }
                </style>
            </head>
            <body>
                <div class="card">
                    <h1>⚡ Growwise API Gateway</h1>
                    <span class="badge">SYSTEM ONLINE • v1.0.0</span>
                    <p>Welcome to the high-performance Rate Limiter & Analytics engine. The backend is currently processing requests securely.</p>
                    
                    <div class="endpoints">
                        <strong>Available Public Endpoints:</strong><br><br>
                        <code>POST /auth/register</code> - Register a User<br>
                        <code>POST /auth/login</code> - Get an Access Token<br>
                        <code>GET /h2-console</code> - Database Explorer
                    </div>
                </div>
            </body>
            </html>
            """;
        return ResponseEntity.ok(html);
    }
}
