package app.gotrip.user;

import java.util.Locale;
import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UserAccountRepository extends JpaRepository<UserAccount, UUID> {
    Optional<UserAccount> findByUsernameOrEmail(String username, String email);

    default Optional<UserAccount> findByIdentifier(String identifier) {
        String normalized = identifier.strip().toLowerCase(Locale.ROOT);
        return findByUsernameOrEmail(normalized, normalized);
    }
}
