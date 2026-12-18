package app.gotrip.common.error;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import org.springframework.context.annotation.Profile;
import org.springframework.web.bind.annotation.*;

@Profile("dev")
@RestController
@RequestMapping("/test")
public class ErrorTestController {

    public record ValidationRequest(@NotBlank String name) {
    }

    @GetMapping("/not-found")
    public String testNotFound() {
        throw new NotFoundException("Test Not Found Exception");
    }

    @GetMapping("/boom")
    public String testBoom() {
        throw new RuntimeException("secret-db-password");
    }

    @PostMapping("/validation")
    public String testValidation(@Valid @RequestBody ValidationRequest request) {
        throw new IllegalArgumentException("Test Validation Exception with name: " + request.name);
    }
}
