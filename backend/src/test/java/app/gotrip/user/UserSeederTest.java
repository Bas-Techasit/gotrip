package app.gotrip.user;

import static org.junit.jupiter.api.Assertions.*;

import app.gotrip.TestcontainersConfiguration;
import app.gotrip.common.PasswordConfig;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.DefaultApplicationArguments;
import org.springframework.boot.data.jpa.test.autoconfigure.DataJpaTest;
import org.springframework.context.annotation.Import;
import org.springframework.security.crypto.password.PasswordEncoder;

@DataJpaTest
@Import({TestcontainersConfiguration.class, PasswordConfig.class})
public class UserSeederTest {
    private static final String PASSWORD = "password";

    @Autowired private PasswordEncoder passwordEncoder;
    @Autowired private UserAccountRepository userAccountRepository;

    private UserSeeder createSeeder(String password) {
        return new UserSeeder(userAccountRepository, passwordEncoder, password);
    }

    @Test
    void ShouldCreateOnlyOneUserAccountWhenSeederRunsTwice() {
        var seeder = createSeeder(PASSWORD);
        var arguments = new DefaultApplicationArguments();

        seeder.run(arguments);
        seeder.run(arguments);

        var accounts = userAccountRepository.findAll();
        assertEquals(1, accounts.size());

        var savedAccount = accounts.getFirst();
        assertNotEquals(PASSWORD, savedAccount.getPasswordHash());
        assertTrue(passwordEncoder.matches(PASSWORD, savedAccount.getPasswordHash()));
    }

    @Test
    void ShouldNotCreateUserAccountWhenPasswordIsEmpty() {
        createSeeder("").run(new DefaultApplicationArguments());

        assertEquals(0, userAccountRepository.count());
    }
}
