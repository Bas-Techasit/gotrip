package app.gotrip;

import org.springframework.boot.SpringApplication;

public class TestGotripApiApplication {

    public static void main(String[] args) {
        SpringApplication.from(GotripApiApplication::main)
                .with(TestcontainersConfiguration.class)
                .run(args);
    }
}
