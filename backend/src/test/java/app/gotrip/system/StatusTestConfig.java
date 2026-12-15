package app.gotrip.system;

import org.springframework.boot.info.BuildProperties;
import org.springframework.boot.test.context.TestConfiguration;
import org.springframework.context.annotation.Bean;

import java.util.Properties;

@TestConfiguration
public class StatusTestConfig {

    private static final String FIXED_TIME_STR = "2024-06-01T00:00:00Z";

    @Bean
    public app.gotrip.common.Clock clock() {
        return new app.gotrip.common.Clock() {
            @Override
            public java.time.Clock getClock() {
                return java.time.Clock.fixed(java.time.Instant.parse(FIXED_TIME_STR), java.time.ZoneOffset.UTC);
            }
        };
    }

    @Bean
    public BuildProperties buildProperties() {
        Properties properties = new Properties();
        properties.setProperty("group", "app.gotrip");
        properties.setProperty("version", "v0.2.0");
        return new BuildProperties(properties);
    }
}
