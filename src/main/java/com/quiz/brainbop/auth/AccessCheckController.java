package com.quiz.brainbop.auth;

import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

/**
 * TEMPORARY: lets you test role-based access in Postman.
 * Delete this class once real quiz endpoints exist (Week 3).
 */
@RestController
@RequestMapping("/api")
public class AccessCheckController {

    @GetMapping("/student/ping")
    @PreAuthorize("hasRole('STUDENT')")
    public Map<String, String> student() {
        return Map.of("message", "Hello STUDENT");
    }

    @GetMapping("/teacher/ping")
    @PreAuthorize("hasAnyRole('TEACHER', 'ADMIN')")
    public Map<String, String> teacher() {
        return Map.of("message", "Hello TEACHER or ADMIN");
    }

    @GetMapping("/admin/ping")
    @PreAuthorize("hasRole('ADMIN')")
    public Map<String, String> admin() {
        return Map.of("message", "Hello ADMIN");
    }
}
