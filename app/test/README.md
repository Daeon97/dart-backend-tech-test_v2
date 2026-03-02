# Test Directory Structure

This directory contains comprehensive unit and integration tests for the Dart backend application. The structure mirrors the `src` directory organization for easy navigation.

## Directory Structure

```
test/
├── core/                                    # Tests for core utilities
│   ├── middleware/
│   │   └── auth_test.dart                  # API authentication middleware tests
│   └── utils/
│       ├── converters/
│       │   └── date_time_converter_test.dart   # DateTime serialization tests
│       └── data_transfer_objects/
│           └── page_d_t_o_test.dart        # Pagination DTO tests
│
└── features/                                # Tests for application features
    ├── feature_flag/
    │   └── data/
    │       └── services/
    │           └── feature_flag_service_test.dart  # Feature flag service tests
    ├── health/
    │   └── presentation/
    │       └── controllers/
    │           └── health_controller_test.dart  # Health check endpoint tests
    └── note/
        ├── data/
        │   ├── data_transfer_objects/
        │   │   └── note_d_t_o_test.dart    # Note DTO serialization tests
        │   └── services/
        │       └── note_service_test.dart  # Note database service tests
        └── presentation/
            └── controllers/
                └── note_controller_test.dart  # Note API endpoint tests
```

## Test Coverage

### Core Module

#### Middleware Tests (`core/middleware/auth_test.dart`)
- API key validation
- Health endpoint bypass
- Request context enrichment
- Error handling and response formats

#### Converter Tests (`core/utils/converters/date_time_converter_test.dart`)
- DateTime to ISO8601 string conversion
- ISO8601 string to DateTime parsing
- Timezone handling
- Round-trip conversion integrity

#### DTO Tests (`core/utils/data_transfer_objects/page_d_t_o_test.dart`)
- Pagination DTO construction
- JSON serialization/deserialization
- Pagination calculations
- Empty results handling

### Feature Modules

#### Note Feature
**Service Tests** (`features/note/data/services/note_service_test.dart`)
- Create note with and without content
- List notes with pagination
- Retrieve note by ID
- Update note and handle not-found cases
- Delete note and verify removal
- Database interactions (mocked)

**DTO Tests** (`features/note/data/data_transfer_objects/note_d_t_o_test.dart`)
- Constructor with all fields
- Constructor with optional fields
- JSON serialization
- JSON deserialization
- DTO equality comparison

**Controller Tests** (`features/note/presentation/controllers/note_controller_test.dart`)
- Create note with valid input
- Validation errors (title/content)
- List notes with pagination
- Query parameter validation
- Get note by ID
- Update and delete operations
- HTTP status code verification

#### Health Feature
**Controller Tests** (`features/health/presentation/controllers/health_controller_test.dart`)
- Health check endpoint returns 200 OK
- Correct JSON response format
- Content-type header validation
- Works with all HTTP methods

#### Feature Flag Feature
**Service Tests** (`features/feature_flag/data/services/feature_flag_service_test.dart`)
- Tier detection from API key
- Feature flags per tier:
  - Sandbox: Notes CRUD only
  - Standard: Notes CRUD + OAuth
  - Enhanced: Previous + Advanced Reports
  - Enterprise: All features + SSO/SAML
- Feature progression validation
- Case-sensitivity handling

## Running Tests

### Run all tests
```bash
cd app
dart test
```

### Run tests in a specific file
```bash
dart test test/features/note/data/services/note_service_test.dart
```

### Run tests in a specific directory
```bash
dart test test/features/note/
```

### Run tests with coverage
```bash
dart pub global activate coverage
dart test --coverage=coverage
format_coverage --packages=.packages --report-on=lib --in=coverage --out=coverage/lcov.info
```

### Run tests in watch mode
```bash
dart test --watch
```

## Testing Patterns

### Mocking
- Uses `mockito` package for creating mock objects
- Mocks are auto-generated using `@GenerateMocks` annotation
- Run `dart run build_runner build` to generate mock files

### Arrange-Act-Assert Pattern
All tests follow the AAA pattern:
```dart
test('description', () {
  // Arrange - Setup test data
  // Act - Execute the function
  // Assert - Verify the results
});
```

### Test Grouping
Tests are organized using `group()` for logical organization and cleaner output:
```dart
group('FeatureName', () {
  group('specificFunctionality', () {
    test('behavior', () { ... });
  });
});
```

## Dependencies

Test dependencies in `pubspec.yaml`:
- `test: ^1.24.9` - Testing framework
- `mockito: ^6.4.0` - Mocking library

## Best Practices

1. **Descriptive Names**: Test names clearly describe what is being tested
2. **Single Responsibility**: Each test verifies one specific behavior
3. **Isolation**: Tests don't depend on each other and can run in any order
4. **Mock External Dependencies**: Database, services, and network calls are mocked
5. **Edge Cases**: Tests cover happy paths, error cases, and boundary conditions
6. **Fixtures**: `setUp()` initializes common test data
7. **Assertions**: Use specific assertions for better error messages

## Adding New Tests

When adding new features:

1. Create test file mirroring the source structure
2. Add `_test.dart` suffix to the filename
3. Import necessary testing utilities and the code under test
4. Use `@GenerateMocks` for dependencies that need mocking
5. Follow the AAA pattern and grouping conventions
6. Run tests locally before pushing changes

## Coverage Goals

Current test coverage targets:
- **Services**: >85%
- **Controllers**: >80%
- **DTOs**: >90%
- **Utilities**: >85%
- **Middleware**: >80%

## Continuous Integration

Tests are run automatically on:
- Pull requests
- Commits to main branch
- All code changes should pass tests locally before submission

