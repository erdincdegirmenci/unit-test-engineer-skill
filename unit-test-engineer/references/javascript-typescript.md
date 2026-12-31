# JavaScript and TypeScript

**Recognizing it:** `package.json` (`scripts.test`, `devDependencies`), `jest.config.*`, `vitest.config.*`, `vite.config.*`, `karma.conf.js`, `angular.json`. Find the package manager from the lock file and do not use another one. Keep the ESM / CommonJS setting.

## Running

```text
npx vitest run src/order-service.test.ts
npx jest src/order-service.test.ts
npx ng test --watch=false
```

Do not leave it in watch mode.

## Coverage

```text
npx vitest run --coverage --coverage.reporter=lcov --coverage.reportsDirectory=<empty folder>
npx jest --coverage --coverageReporters=lcov --coverageDirectory=<empty folder>
npx ng test --watch=false --coverage
```

- Vitest also needs `@vitest/coverage-v8` or `@vitest/coverage-istanbul`; if it is missing, put it in the plan.
- In Angular, the option may be `--coverage` or `--code-coverage` depending on the version.
- Files that are never loaded may be left out of the report, which makes the percentage look high. Specify the files to measure with `collectCoverageFrom` in Jest and `coverage.include` in Vitest.

## Framework

| Type | Approach |
|---|---|
| React, Next.js | Testing Library; test what the user sees (`getByRole`). Test logic through the hook or function |
| Angular | Services directly; `TestBed` for components |
| Vue, Nuxt | Vue Test Utils or Testing Library; test the store separately |
| Node.js, Express | Handler and service directly; do not listen on a port |
| NestJS | Create the class directly, or provide a fake provider with `Test.createTestingModule` |

## Pitfalls

- An assertion with a forgotten `await` always passes: `await expect(...).rejects.toThrow(...)`.
- Restore fake clocks and mocks at the end of the test. A module mock is moved to the top of the file (hoisting).
- Write concrete assertions instead of large snapshots.
- If the test environment needs a DOM, `jsdom` or the project's equivalent must be configured.

## If there is no test setup

Vitest in a Vite project; in Angular, the CLI's default for that version; otherwise Vitest or Jest, whichever fits the build setup; `node:test` if no extra package is wanted. Add a `test` script to `package.json` that does not stay in watch mode.
