package com.askable.whoami;

import org.springframework.boot.SpringApplication;

public class TestWhoamiApplication {

    public static void main(String[] args) {
        SpringApplication.from(WhoamiApplication::main).with(TestcontainersConfiguration.class).run(args);
    }

}
