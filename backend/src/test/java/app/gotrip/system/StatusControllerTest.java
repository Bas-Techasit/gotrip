package app.gotrip.system;

import org.junit.jupiter.api.Nested;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.context.annotation.Import;
import org.springframework.core.env.Environment;
import org.springframework.test.context.TestPropertySource;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;


import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@WebMvcTest(controllers = StatusController.class)
@Import(StatusTestConfig.class)
public class StatusControllerTest {

    @Autowired
    MockMvc mockMvc;

    @Nested
    @TestPropertySource(properties = { "spring.profiles.active=dev", "spring.application.name=gotrip-api" })
        class DevEnvironmentTests {
            @Test
            void shouldReturn200WithDevEnvironmentWhenGetStatus() throws Exception {

                mockMvc.perform(get("/api/v1/status"))
                    .andExpect(status().isOk())
                    .andExpect(jsonPath("$.service").value("gotrip-api"))
                    .andExpect(jsonPath("$.version").value("0.2.0-SNAPSHOT"))
                    .andExpect(jsonPath("$.environment").value("dev"))
                    .andExpect(jsonPath("$.serverTime").value("2024-06-01T00:00:00Z"));
            }
        }

    @Nested
    @TestPropertySource(properties = { "spring.profiles.active=staging", "spring.application.name=gotrip-api" })
    class StagingEnvironmentTests {

        @Test
        void shouldReturn200WithStagingEnvironmentWhenGetStatus() throws Exception {
            mockMvc.perform(get("/api/v1/status"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.service").value("gotrip-api"))
                .andExpect(jsonPath("$.version").value("0.2.0-SNAPSHOT"))
                .andExpect(jsonPath("$.environment").value("staging"))
                .andExpect(jsonPath("$.serverTime").value("2024-06-01T00:00:00Z"));
        }
    }
}
