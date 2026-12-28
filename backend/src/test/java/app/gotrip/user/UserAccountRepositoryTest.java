package app.gotrip.user;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

import app.gotrip.TestcontainersConfiguration;
import app.gotrip.common.PasswordConfig;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.data.jpa.test.autoconfigure.DataJpaTest;
import org.springframework.boot.jpa.test.autoconfigure.TestEntityManager;
import org.springframework.context.annotation.Import;
import org.springframework.dao.DataIntegrityViolationException;

@DataJpaTest
@Import({TestcontainersConfiguration.class, PasswordConfig.class})
public class UserAccountRepositoryTest {
    private static final String PASSWORD_HASH = "hash";
    private static final String USERNAME = "nont_t";
    private static final String EMAIL = "nont_t@example.com";

    @Autowired private UserAccountRepository userAccountRepository;
    @Autowired private TestEntityManager testEntityManager;

    @BeforeEach
    void setup() {
        userAccountRepository.saveAndFlush(new UserAccount(USERNAME, EMAIL, "นนท์", "hash"));
        testEntityManager.clear();
    }

    @Test
    void ShouldReturnUserAccountWhenUsernameIsUsedAsIdentifier() {
        var user = userAccountRepository.findByIdentifier(USERNAME).orElseThrow();

        assertEquals(USERNAME, user.getUsername());
    }

    @Test
    void ShouldReturnUserAccountWhenEmailIsUsedAsIdentifier() {
        var user = userAccountRepository.findByIdentifier(EMAIL).orElseThrow();

        assertEquals(USERNAME, user.getUsername());
    }

    @Test
    void ShouldReturnUserAccountWhenUsernameIdentifierHasSurroundingWhitespaceAndDifferentCase() {
        var user = userAccountRepository.findByIdentifier(" Nont_t ").orElseThrow();

        assertEquals(USERNAME, user.getUsername());
    }

    @Test
    void ShouldThrowDataIntegrityViolationExceptionWhenSavingUserAccountWithDuplicateUsername() {
        var duplicateUser = new UserAccount(USERNAME, "abcde@example.com", "ABCD", PASSWORD_HASH);

        assertThrows(
                DataIntegrityViolationException.class,
                () -> userAccountRepository.saveAndFlush(duplicateUser));
    }
}
