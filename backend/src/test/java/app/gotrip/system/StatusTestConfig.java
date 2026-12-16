package app.gotrip.system;

import app.gotrip.common.ClockConfig;
import org.springframework.boot.info.BuildProperties;
import org.springframework.boot.test.context.TestConfiguration;
import org.springframework.context.annotation.Bean;

import java.util.Properties;

@TestConfiguration
public class StatusTestConfig {

    private static final String FIXED_TIME_STR = "2024-06-01T00:00:00Z";

    @Bean
    public java.time.Clock clock() {
        return java.time.Clock.fixed(java.time.Instant.parse(FIXED_TIME_STR), java.time.ZoneOffset.UTC);
    }

    @Bean
    public BuildProperties buildProperties() {
        Properties properties = new Properties();
        properties.setProperty("group", "app.gotrip");
        properties.setProperty("version", "0.2.0-SNAPSHOT");
        return new BuildProperties(properties);
    }
}
