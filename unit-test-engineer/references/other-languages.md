# Other languages

1. **Look for evidence in the project:** test folder, dependency file, CI step, existing tests. This is the most reliable source.
2. **If there is none, check the official documentation:** the tool recommended by the language or framework. If you have no web access, say that the information has not been verified.
3. **Make a single suggestion:** tool, reason, supported version, install command, documentation link. Do not install it without approval.
4. **Start with one test;** once it works, add the others.
5. **Coverage:** if the tool produces Cobertura, JaCoCo XML or LCOV, `coverage.ps1` reads it. If it does not, do not start the `coverage` loop.

Selection criteria: a tool that is maintained, supports the project's version, runs from the command line and reports failure through its exit code.

SQL and stored procedure tests need a database. Work only on a test database the user points to, and with approval.
