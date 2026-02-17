package com.oceanview.hotel.config;

import com.oceanview.hotel.entity.Role;
import com.oceanview.hotel.entity.User;
import com.oceanview.hotel.repository.RoleRepository;
import com.oceanview.hotel.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
public class DataInitializer implements CommandLineRunner {

    private final RoleRepository roleRepository;
    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;

    @Override
    public void run(String... args) {
        if (roleRepository.count() == 0) {
            Role adminRole = roleRepository.save(Role.builder().name("ADMIN").build());
            roleRepository.save(Role.builder().name("STAFF").build());

            userRepository.save(User.builder()
                    .username("admin")
                    .password(passwordEncoder.encode("admin123"))
                    .role(adminRole)
                    .build());
            System.out.println("Seeded database with default roles and admin user.");
        }
    }
}
