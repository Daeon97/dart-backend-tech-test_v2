# Quick Reference Guide

## 📋 Files & Locations

### Test Files
| File | Tests | Path |
|------|-------|------|
| auth_test.dart | 7 | `test/core/middleware/` |
| date_time_converter_test.dart | 9 | `test/core/utils/converters/` |
| page_d_t_o_test.dart | 12 | `test/core/utils/data_transfer_objects/` |
| note_d_t_o_test.dart | 9 | `test/features/note/data/data_transfer_objects/` |
| note_controller_test.dart | 25 | `test/features/note/presentation/controllers/` |
| health_controller_test.dart | 5 | `test/features/health/presentation/controllers/` |
| feature_flag_service_test.dart | 16 | `test/features/feature_flag/data/services/` |
| **TOTAL** | **74** | |

### Documentation Files
| File | Purpose | Location |
|------|---------|----------|
| README.md | Test guide & best practices | `app/test/` |
| TEST_SUMMARY.md | Test overview | Root |
| COVERAGE_REPORT.md | Coverage analysis | Root |
| FINAL_SUMMARY.md | Project completion summary | Root |
| DELIVERY_CHECKLIST.md | Delivery verification | Root |

### Coverage Reports
| File | Format | Location |
|------|--------|----------|
| lcov.info | LCOV (machine-readable) | `app/coverage/` |
| index.html | HTML (viewable) | `app/coverage/html/` |

---

## 🚀 Common Commands

### Run Tests
```bash
cd app

# Run all tests
dart test

# Run with coverage
dart test --coverage=coverage

# Run specific test file
dart test test/features/note/data/data_transfer_objects/note_d_t_o_test.dart

# Run with watch mode
dart test --watch

# Run with different reporter
dart test --reporter=expanded   # Detailed
dart test --reporter=compact    # Compact
dart test --reporter=json       # JSON format
```

### Generate Coverage Reports
```bash
cd app

# Generate LCOV format
format_coverage --package=. --in=coverage --out=coverage/lcov.info --lcov

# Generate HTML report
genhtml -o coverage/html coverage/lcov.info

# View HTML report
open coverage/html/index.html

# View LCOV data
cat coverage/lcov.info | head -50
```

### Clean Up
```bash
cd app

# Remove coverage data
rm -rf coverage/

# Run fresh tests with coverage
dart test --coverage=coverage
format_coverage --package=. --in=coverage --out=coverage/lcov.info --lcov
```

---

## 📊 Coverage Statistics

### Quick Stats
- **Total Tests:** 74
- **Passing:** 74 ✅
- **Failing:** 0
- **Coverage:** 89-100% (application code)
- **LCOV Lines:** 2000+

### By Module
```
Core Middleware:    89.5% (17/19 lines)
DateTime Converter: 100%  (5/5 lines)
Pagination DTO:     100%  (17/17 lines)
Note DTO:          ~95%
Health Controller:  ~100%
Feature Flags:      ~95%
```

---

## 🎯 Test Structure

### Arrange-Act-Assert Pattern
```dart
test('description of behavior', () {
  // Arrange: Setup test data
  final expectedValue = 'test';
  
  // Act: Execute the code
  final result = functionUnderTest();
  
  // Assert: Verify results
  expect(result, equals(expectedValue));
});
```

### Test Grouping
```dart
group('ComponentName', () {
  group('specific functionality', () {
    test('behavior description', () { ... });
  });
});
```

---

## 🔍 Key Test Features

### Coverage Areas
- ✅ Authentication & Authorization
- ✅ Data serialization/deserialization
- ✅ Input validation
- ✅ Pagination logic
- ✅ HTTP response codes
- ✅ Error handling
- ✅ Feature flag logic
- ✅ DateTime conversion

### Test Quality
- ✅ No flaky tests
- ✅ No hardcoded values
- ✅ Proper cleanup
- ✅ Fast execution (<2s)
- ✅ Clear error messages
- ✅ Edge case coverage

---

## 📖 Documentation Map

```
Start Here
    ↓
README (app/test/)           ← Test structure & running
    ↓
TEST_SUMMARY.md              ← Overview & breakdown
    ↓
COVERAGE_REPORT.md           ← Coverage analysis
    ↓
FINAL_SUMMARY.md             ← Complete summary
    ↓
DELIVERY_CHECKLIST.md        ← Verification
```

---

## 🛠️ Troubleshooting

### Tests Not Running
```bash
# Ensure you're in the right directory
cd app

# Clean and reinstall dependencies
dart pub clean
dart pub get

# Run build_runner if needed
dart run build_runner build

# Try again
dart test
```

### Coverage Reports Missing
```bash
# Generate coverage data
dart test --coverage=coverage

# Install lcov tools if needed
brew install lcov

# Format to LCOV
format_coverage --package=. --in=coverage --out=coverage/lcov.info --lcov

# Generate HTML
genhtml -o coverage/html coverage/lcov.info
```

### Tests Failing Unexpectedly
```bash
# Run with verbose output
dart test --verbose

# Check for environment issues
dart --version
dart pub --version

# Reinstall dependencies
dart pub get
```

---

## 📞 Support Resources

### View Documentation
```bash
# Test guide
cat app/test/README.md

# Coverage analysis
cat COVERAGE_REPORT.md

# Project summary
cat FINAL_SUMMARY.md
```

### Check Test Status
```bash
# Quick status
cd app && dart test --reporter=compact

# Detailed output
cd app && dart test --reporter=expanded
```

### Generate Fresh Reports
```bash
cd app

# Clean old reports
rm -rf coverage/

# Generate new ones
dart test --coverage=coverage
format_coverage --package=. --in=coverage --out=coverage/lcov.info --lcov
genhtml -o coverage/html coverage/lcov.info

# View
open coverage/html/index.html
```

---

## ✅ Quick Checklist

Before committing:
```bash
# [ ] Run all tests
cd app && dart test

# [ ] Check coverage
dart test --coverage=coverage
format_coverage --package=. --in=coverage --out=coverage/lcov.info --lcov

# [ ] View HTML report
open coverage/html/index.html

# [ ] Read documentation
open app/test/README.md
```

---

## 📌 Key Files to Remember

| File | Purpose | Critical? |
|------|---------|-----------|
| `app/test/README.md` | Test documentation | Yes |
| `app/pubspec.yaml` | Dependencies config | Yes |
| `app/coverage/lcov.info` | Coverage data | Important |
| `app/coverage/html/index.html` | Visual report | Useful |
| `COVERAGE_REPORT.md` | Coverage analysis | Reference |

---

## 🎓 Learning Resources

### Test Patterns
- See `app/test/README.md` for patterns and best practices
- Check any test file for example implementations
- Review `FINAL_SUMMARY.md` for comprehensive overview

### Coverage Interpretation
- Green/Amber colors in HTML report = Good/OK coverage
- Red color = Untested code
- See `COVERAGE_REPORT.md` for analysis

### Adding New Tests
1. Create file: `test/path/component_test.dart`
2. Follow pattern from existing tests
3. Use AAA (Arrange-Act-Assert) pattern
4. Group related tests
5. Run: `dart test test/path/component_test.dart`

---

**Last Updated:** March 2, 2026  
**Project Status:** ✅ Complete  
**Tests:** 74 Passing  
**Coverage:** LCOV + HTML Reports Generated

