package io.github.ielammari.bridge;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;

import org.springframework.boot.test.context.TestConfiguration;
import org.springframework.boot.testcontainers.service.connection.ServiceConnection;
import org.springframework.context.annotation.Bean;
import org.springframework.test.context.DynamicPropertyRegistrar;
import org.springframework.util.FileSystemUtils;
import org.testcontainers.postgresql.PostgreSQLContainer;

/**
 * A throwaway PostgreSQL 16 for the tests, migrated by the demo chain, so it
 * holds the demonstration accounts and data with dates counted from today.
 * CVs go to a temporary directory, removed when the context closes.
 */
@TestConfiguration(proxyBeanMethods = false)
class TestDatabase {

	/** Static, so every context of the run shares one container. */
	private static final PostgreSQLContainer POSTGRES = new PostgreSQLContainer("postgres:16");

	@Bean
	@ServiceConnection
	PostgreSQLContainer postgres() {
		return POSTGRES;
	}

	@Bean
	TemporaryDirectory cvDirectory() throws IOException {
		return new TemporaryDirectory(Files.createTempDirectory("bridge-test-cv"));
	}

	@Bean
	DynamicPropertyRegistrar cvDirectoryProperty(TemporaryDirectory cvDirectory) {
		return registry -> registry.add("bridge.storage.cv-dir", () -> cvDirectory.path().toString());
	}

	record TemporaryDirectory(Path path) implements AutoCloseable {

		@Override
		public void close() throws IOException {
			FileSystemUtils.deleteRecursively(path);
		}

	}

}
