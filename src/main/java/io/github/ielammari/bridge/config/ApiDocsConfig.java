package io.github.ielammari.bridge.config;

import org.springframework.context.annotation.Configuration;

import io.swagger.v3.oas.annotations.OpenAPIDefinition;
import io.swagger.v3.oas.annotations.enums.SecuritySchemeType;
import io.swagger.v3.oas.annotations.info.Info;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.security.SecurityScheme;

/**
 * Describes the API that springdoc publishes at /v3/api-docs and
 * /swagger-ui.html. Every operation takes the bearer token from
 * POST /api/v1/auth/login, except those marked with an empty
 * {@code @SecurityRequirements}.
 */
@Configuration
@OpenAPIDefinition(
		info = @Info(title = "Bridge API", version = "v1"),
		security = @SecurityRequirement(name = ApiDocsConfig.BEARER))
@SecurityScheme(name = ApiDocsConfig.BEARER, type = SecuritySchemeType.HTTP, scheme = "bearer", bearerFormat = "JWT")
public class ApiDocsConfig {

	static final String BEARER = "bearer";

}
