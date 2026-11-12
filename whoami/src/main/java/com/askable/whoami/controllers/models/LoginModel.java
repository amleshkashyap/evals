package com.askable.whoami.controllers.models;

import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class LoginModel {
    @NotNull
    private String email;
    @NotNull
    private String password;
}
