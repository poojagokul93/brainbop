package com.quiz.brainbop.auth.dto;

import com.quiz.brainbop.user.Role;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

public record RegisterRequest(
        @NotBlank @Size(max = 100) String name,
        @NotBlank @Email @Size(max = 150) String email,
        // BCrypt only uses the first 72 bytes, so cap the length there
        @NotBlank @Size(min = 8, max = 72) String password,
        @NotNull Role role
) {
}
