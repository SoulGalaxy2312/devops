package dev.learn.devops;

import java.util.Map;
import java.time.Instant;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HelloController {
    @Value("${app.environment:local}")
    private String environment;

    @GetMapping("/api/hello")
    public Map<String, String> hello() {
        return Map.of(
                "message", "Hello from the DevOps demo app",
                "environment", environment,
                "timestamp", Instant.now().toString());
    }
}
