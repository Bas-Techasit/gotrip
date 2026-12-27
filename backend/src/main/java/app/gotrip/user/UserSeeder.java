package app.gotrip.user;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

@Component
public class UserSeeder implements ApplicationRunner {
    private static final Logger log = LoggerFactory.getLogger(UserSeeder.class);
    private static final String USERNAME = "nont_t";

    private final UserAccountRepository userAccountRepository;
    private final PasswordEncoder passwordEncoder;
    private final String password;

    public UserSeeder(
            UserAccountRepository userAccountRepository,
            PasswordEncoder passwordEncoder,
            @Value("${SEED_USER_PASSWORD:}") String password) {

        this.userAccountRepository = userAccountRepository;
        this.passwordEncoder = passwordEncoder;
        this.password = password;
    }

    @Override
    public void run(ApplicationArguments args) {
        if (this.password.isBlank()) {
            log.warn("ไม่ได้ตั้ง SEED_USER_PASSWORD จึงไม่สร้างบัญชี seed");
            return;
        }

        if (userAccountRepository.findByIdentifier(USERNAME).isPresent()) {
            return;
        }

        userAccountRepository.save(
                new UserAccount(
                        USERNAME, "nont_t@example.com", "นนท์", passwordEncoder.encode(password)));
        log.info("สร้างบัญชี seed {} แล้ว", USERNAME);
    }
}
