package app.gotrip.common;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class ClockConfig {

    @Bean
    public java.time.Clock clock() {
        return java.time.Clock.systemUTC();
    }
}
