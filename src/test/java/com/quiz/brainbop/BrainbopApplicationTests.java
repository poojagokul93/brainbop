package com.quiz.brainbop;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.testcontainers.service.connection.ServiceConnection;
import org.testcontainers.containers.MySQLContainer;
import org.testcontainers.junit.jupiter.Container;
import org.testcontainers.junit.jupiter.Testcontainers;

/**
 * Starts a throwaway MySQL in Docker, runs the Flyway migrations and lets
 * Hibernate validate the schema. Requires Docker to be running.
 */
@SpringBootTest(properties = "app.jwt.secret=test-secret-for-unit-tests-only-1234567890")
@Testcontainers
class BrainbopApplicationTests {

    @Container
    @ServiceConnection
    static MySQLContainer<?> mysql = new MySQLContainer<>("mysql:8.4");

    @Test
    void contextLoads() {
    }
}
