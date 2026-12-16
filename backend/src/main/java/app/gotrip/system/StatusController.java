package app.gotrip.system;

import app.gotrip.api.SystemApi;
import app.gotrip.api.model.Status;
import app.gotrip.common.ClockConfig;
import org.springframework.boot.context.config.Profiles;
import org.springframework.boot.info.BuildProperties;
import org.springframework.core.env.Environment;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RestController;

import java.time.Clock;
import java.time.OffsetDateTime;

@RestController
public class StatusController implements SystemApi {

    private final Environment environment;
    private final BuildProperties buildProperties;
    private final Clock clock;

    public StatusController(Environment environment, BuildProperties buildProperties, Clock clock) {
        this.environment = environment;
        this.buildProperties = buildProperties;
        this.clock = clock;
    }

    @Override
    public ResponseEntity<Status> getStatus() {
        return ResponseEntity.ok(
                new Status(
                        environment.getProperty("spring.application.name", "Unknown"),
                        buildProperties.getVersion(),
                        Status.EnvironmentEnum.fromValue(environment.matchesProfiles("staging") ? "staging" : "dev"),
                        OffsetDateTime.now(clock)
                )
        );
    }
}
