# PHP and Ruby

## PHP

- `composer.json`, `phpunit.xml(.dist)`. If `pestphp/pest` is present, write in Pest style. For mocking, `createMock` / `createStub`, or Mockery if the project has it.
- Laravel: pure logic in `tests/Unit`; `tests/Feature` starts the application and `RefreshDatabase` resets the database, ask first. Symfony: `KernelTestCase` and `WebTestCase` start the application.

```text
vendor/bin/phpunit --filter OrderServiceTest
vendor/bin/phpunit --coverage-cobertura=<empty folder>/coverage.cobertura.xml
```

Coverage needs PCOV or Xdebug (`XDEBUG_MODE=coverage`). If there is no test setup, a `phpunit/phpunit` version that fits the PHP version, as a development dependency.

## Ruby

- `spec/` is RSpec, `test/` is Minitest. `instance_double` prevents mocking a method that does not exist. If saving is not needed, `build` or `build_stubbed`. In Rails, `travel_to` for time.

```text
bundle exec rspec spec/services/order_service_spec.rb
bin/rails test test/services/order_service_test.rb
```

Coverage: if the project has SimpleCov, use it with an LCOV or Cobertura formatter; if not, put it in the plan. If there is no test setup, the built-in Minitest in Rails, or `rspec-rails` if the team wants it.
