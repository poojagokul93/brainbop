package com.quiz.brainbop.user;

/** What we send to the client. Never expose the entity (it holds the password hash). */
public record UserResponse(Long id, String name, String email, Role role) {

    public static UserResponse from(User user) {
        return new UserResponse(user.getId(), user.getName(), user.getEmail(), user.getRole());
    }
}
