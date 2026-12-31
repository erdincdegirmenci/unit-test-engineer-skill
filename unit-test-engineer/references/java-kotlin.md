# Java and Kotlin

**Recognizing it:** Maven `pom.xml`; Gradle `build.gradle(.kts)`, `gradle/libs.versions.toml`. Find the target's module. `org.junit.jupiter` is JUnit 5 and later, `org.junit.Test` is JUnit 4; do not mix them in one class.

## Running

If there is a wrapper, use it (in PowerShell `.\mvnw.cmd`, `.\gradlew.bat`).

```text
./mvnw test -Dtest=OrderServiceTest
./gradlew test --tests "*OrderServiceTest"
```

In multi-module projects, Maven `-pl <module> -am`, Gradle `:<module>:test`. `*IT` classes and the `integrationTest` task are integration tests; do not run them.

## Coverage

| Tool | Report |
|---|---|
| Maven, JaCoCo plugin defined | `target/site/jacoco/jacoco.xml` |
| Gradle, `jacoco` plugin defined | `jacocoTestReport` and `xml.required = true`; `build/reports/jacoco/` |

If the plugin is not defined, adding it changes the build file; put it in the plan and get approval. If the Surefire `argLine` value is fixed, the JaCoCo agent may not load; check this if you see 0%.

## Spring Boot

| To test | Use |
|---|---|
| Service, business rule | JUnit and Mockito; do not start a context |
| Controller | `@WebMvcTest` and MockMvc (`@WebFluxTest` for reactive) |
| Repository | `@DataJpaTest`; close to integration, ask first |

- Do not use `@SpringBootTest` by default: it starts the whole application.
- `@MockBean` was deprecated in 3.4 and replaced by `@MockitoBean`. Test starters and package names change between major versions; verify imports against the version in the project.
- `@Transactional`, `@Cacheable` and `@PreAuthorize` do not work in a plain unit test; do not write expectations that depend on them.

## Pitfalls

- Mockito's `UnnecessaryStubbingException` usually means too much setup; do not silence it with `lenient`.
- Pass in a `Clock` for time. Watch the scale when comparing `BigDecimal` (`isEqualByComparingTo`).
- In Kotlin, MockK if the project has it; `runTest` for coroutines.
- In Quarkus, test business rules with plain JUnit; `@QuarkusTest` starts the application.

## If there is no test setup

`spring-boot-starter-test` for Spring Boot; otherwise JUnit Jupiter and, if needed, `mockito-junit-jupiter`. Gradle needs `useJUnitPlatform()`. If a BOM manages the version, do not write one by hand.
