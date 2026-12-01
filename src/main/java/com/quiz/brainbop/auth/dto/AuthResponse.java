package com.quiz.brainbop.auth.dto;

import com.quiz.brainbop.user.UserResponse;

public record AuthResponse(
        String token,
        String tokenType,
        long expiresInSeconds,
        UserResponse user
) {
}
