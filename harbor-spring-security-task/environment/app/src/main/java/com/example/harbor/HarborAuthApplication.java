package com.example.harbor;

import com.example.harbor.model.AppUser;
import com.example.harbor.repository.UserRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.security.crypto.password.PasswordEncoder;

@SpringBootApplication
public class HarborAuthApplication {
    public static void main(String[] args) { SpringApplication.run(HarborAuthApplication.class, args); }

    @Bean
    CommandLineRunner seedUsers(UserRepository users, PasswordEncoder encoder) {
        return args -> {
            if (users.findByUsername("admin").isEmpty()) {
                users.save(new AppUser("admin", encoder.encode("admin123"), "ROLE_ADMIN"));
            }
        };
    }
}
