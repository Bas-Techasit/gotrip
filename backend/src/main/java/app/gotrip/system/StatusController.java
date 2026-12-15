package app.gotrip.system;

import app.gotrip.api.SystemApi;
import app.gotrip.api.model.Status;
import app.gotrip.common.Clock;
import org.springframework.boot.info.BuildProperties;
import org.springframework.core.env.Environment;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RestController;

import java.time.OffsetDateTime;

@RestController
public class StatusController implements SystemApi {

    Environment environment;
    BuildProperties buildProperties;
    Clock clock;

    public StatusController(Environment environment, BuildProperties buildProperties, Clock clock) {
        this.environment = environment;
        this.buildProperties = buildProperties;
        this.clock = clock;
    }

    @Override
    public ResponseEntity<Status> getStatus() {
        String activeProfile = environment.getProperty("spring.profiles.active");
        return ResponseEntity.ok(
                new Status(
                        environment.getProperty("spring.application.name", "Unknown"),
                        buildProperties.getVersion(),
                        Status.EnvironmentEnum.fromValue("staging".equals(activeProfile) ? "staging" : "dev"),
                        OffsetDateTime.now(clock.getClock())
                )
        );
    }
}
