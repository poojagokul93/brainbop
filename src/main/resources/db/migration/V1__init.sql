-- =========================================================
-- V1: Initial schema for BrainBop (AI Quiz Platform)
-- =========================================================

CREATE TABLE users (
    id            BIGINT       NOT NULL AUTO_INCREMENT,
    name          VARCHAR(100) NOT NULL,
    email         VARCHAR(150) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role          VARCHAR(20)  NOT NULL,
    enabled       BOOLEAN      NOT NULL DEFAULT TRUE,
    created_at    TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    CONSTRAINT uk_users_email UNIQUE (email),
    CONSTRAINT chk_users_role CHECK (role IN ('ADMIN', 'TEACHER', 'STUDENT'))
) ENGINE=InnoDB;

CREATE TABLE categories (
    id          BIGINT       NOT NULL AUTO_INCREMENT,
    name        VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    PRIMARY KEY (id),
    CONSTRAINT uk_categories_name UNIQUE (name)
) ENGINE=InnoDB;

CREATE TABLE quizzes (
    id             BIGINT       NOT NULL AUTO_INCREMENT,
    title          VARCHAR(200) NOT NULL,
    description    TEXT,
    category_id    BIGINT       NOT NULL,
    created_by     BIGINT       NOT NULL,
    difficulty     VARCHAR(10)  NOT NULL,
    time_limit_min INT          NOT NULL DEFAULT 30,
    status         VARCHAR(15)  NOT NULL DEFAULT 'DRAFT',
    created_at     TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at     TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
                                ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    CONSTRAINT fk_quizzes_category FOREIGN KEY (category_id) REFERENCES categories (id),
    CONSTRAINT fk_quizzes_creator  FOREIGN KEY (created_by)  REFERENCES users (id),
    CONSTRAINT chk_quizzes_difficulty CHECK (difficulty IN ('EASY', 'MEDIUM', 'HARD')),
    CONSTRAINT chk_quizzes_status     CHECK (status IN ('DRAFT', 'PUBLISHED', 'ARCHIVED')),
    CONSTRAINT chk_quizzes_time       CHECK (time_limit_min > 0)
) ENGINE=InnoDB;

CREATE INDEX idx_quizzes_category_status ON quizzes (category_id, status);
CREATE INDEX idx_quizzes_created_by      ON quizzes (created_by);

CREATE TABLE questions (
    id          BIGINT       NOT NULL AUTO_INCREMENT,
    quiz_id     BIGINT       NOT NULL,
    text        TEXT         NOT NULL,
    difficulty  VARCHAR(10)  NOT NULL,
    topic       VARCHAR(100) NOT NULL,
    explanation TEXT,
    source      VARCHAR(10)  NOT NULL DEFAULT 'MANUAL',
    status      VARCHAR(10)  NOT NULL DEFAULT 'DRAFT',
    created_at  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    CONSTRAINT fk_questions_quiz FOREIGN KEY (quiz_id) REFERENCES quizzes (id) ON DELETE CASCADE,
    CONSTRAINT chk_questions_difficulty CHECK (difficulty IN ('EASY', 'MEDIUM', 'HARD')),
    CONSTRAINT chk_questions_source     CHECK (source IN ('MANUAL', 'AI')),
    CONSTRAINT chk_questions_status     CHECK (status IN ('DRAFT', 'APPROVED'))
) ENGINE=InnoDB;

CREATE INDEX idx_questions_quiz  ON questions (quiz_id);
CREATE INDEX idx_questions_topic ON questions (topic, difficulty);

CREATE TABLE options (
    id          BIGINT       NOT NULL AUTO_INCREMENT,
    question_id BIGINT       NOT NULL,
    text        VARCHAR(500) NOT NULL,
    is_correct  BOOLEAN      NOT NULL DEFAULT FALSE,
    PRIMARY KEY (id),
    CONSTRAINT fk_options_question FOREIGN KEY (question_id) REFERENCES questions (id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE INDEX idx_options_question ON options (question_id);

CREATE TABLE quiz_attempts (
    id           BIGINT       NOT NULL AUTO_INCREMENT,
    user_id      BIGINT       NOT NULL,
    quiz_id      BIGINT       NOT NULL,
    status       VARCHAR(15)  NOT NULL DEFAULT 'IN_PROGRESS',
    started_at   TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    submitted_at TIMESTAMP    NULL,
    score        DECIMAL(5,2) NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_attempts_user FOREIGN KEY (user_id) REFERENCES users (id),
    CONSTRAINT fk_attempts_quiz FOREIGN KEY (quiz_id) REFERENCES quizzes (id),
    CONSTRAINT chk_attempts_status CHECK (status IN ('IN_PROGRESS', 'SUBMITTED', 'EXPIRED'))
) ENGINE=InnoDB;

CREATE INDEX idx_attempts_user_quiz ON quiz_attempts (user_id, quiz_id);
CREATE INDEX idx_attempts_quiz      ON quiz_attempts (quiz_id);

CREATE TABLE attempt_answers (
    id                 BIGINT  NOT NULL AUTO_INCREMENT,
    attempt_id         BIGINT  NOT NULL,
    question_id        BIGINT  NOT NULL,
    selected_option_id BIGINT  NULL,
    is_correct         BOOLEAN NOT NULL DEFAULT FALSE,
    time_taken_sec     INT     NULL,
    ai_explanation     TEXT    NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_answers_attempt  FOREIGN KEY (attempt_id)         REFERENCES quiz_attempts (id) ON DELETE CASCADE,
    CONSTRAINT fk_answers_question FOREIGN KEY (question_id)        REFERENCES questions (id),
    CONSTRAINT fk_answers_option   FOREIGN KEY (selected_option_id) REFERENCES options (id),
    CONSTRAINT uk_answers_attempt_question UNIQUE (attempt_id, question_id)
) ENGINE=InnoDB;

CREATE INDEX idx_answers_question ON attempt_answers (question_id);

-- Seed data: starter categories
INSERT INTO categories (name, description) VALUES
    ('Java',     'Core Java, collections, concurrency'),
    ('Spring',   'Spring Boot, Spring Data, Spring Security'),
    ('Database', 'SQL, MySQL, indexing, transactions'),
    ('General',  'General knowledge and aptitude');
