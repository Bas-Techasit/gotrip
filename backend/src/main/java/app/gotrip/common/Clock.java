package app.gotrip.common;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class Clock {

    @Bean
    public java.time.Clock getClock(){
        return java.time.Clock.systemUTC();
    }
}
