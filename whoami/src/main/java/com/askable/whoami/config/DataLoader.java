package com.askable.whoami.config;

import com.askable.whoami.models.User;
import com.askable.whoami.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

@Component
public class DataLoader implements CommandLineRunner {
    @Autowired
    private UserRepository userRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Override
    public void run(String... args) throws Exception {
        if (userRepository.count() == 0) {
            User user = new User();
            user.setEmail("admin@gmail.com");
            user.setFirstName("Admin");
            user.setPassword(this.passwordEncoder.encode("admin123"));
            user.setRoleName("ROLE_ADMIN");
            userRepository.save(user);
            User user1 = new User();
            user1.setEmail("user@gmail.com");
            user1.setFirstName("User");
            user1.setPassword(this.passwordEncoder.encode("user123"));
            user1.setRoleName("ROLE_USER");
            userRepository.save(user1);
        }
    }
}