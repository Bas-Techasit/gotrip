package app.gotrip.system;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.context.annotation.Import;
import org.springframework.test.context.TestPropertySource;
import org.springframework.test.web.servlet.MockMvc;

import java.time.Clock;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@WebMvcTest(controllers = StatusController.class)
@Import(StatusTestConfig.class)
@TestPropertySource(properties = {
        "spring.profiles.active=dev",
        "spring.application.name=gotrip-api"
})
public class StatusControllerTest {

    @Autowired
    MockMvc mockMvc;

    @Test
    void shouldReturn200WhenGetStatus() throws Exception {
        mockMvc.perform(get("/api/v1/status"))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.service").exists())
            .andExpect(jsonPath("$.version").exists())
            .andExpect(jsonPath("$.environment").value("dev"))
            .andExpect(jsonPath("$.serverTime").value(Clock.fixed(java.time.Instant.parse("2024-06-01T00:00:00Z"), java.time.ZoneOffset.UTC).instant().toString()));
    }
}
