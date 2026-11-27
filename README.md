# BrainBop - Intelligent AI-powered Quiz Platform

Spring Boot 3 + MySQL 8 + Flyway. (Frontend: Thymeleaf or Angular, decided later.)

## Run locally

1. Copy `.env.example` to `.env` and set your passwords
2. Start MySQL: `docker compose up -d`
3. Run `BrainbopApplication` (Eclipse: Run As > Spring Boot App / Java Application)
4. Check http://localhost:8080/actuator/health -> `{"status":"UP"}`

## Packages (com.quiz.brainbop)

auth, user, quiz, question, attempt, ai, analytics, common
