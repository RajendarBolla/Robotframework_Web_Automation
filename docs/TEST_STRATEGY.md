# Test Strategy

## Objective

Provide a maintainable Robot Framework framework that demonstrates browser automation, test design, failure isolation, and CI validation.

## Test Levels

### Framework validation

The complete suite runs in Robot Framework dry-run mode. This catches:

- Invalid Robot Framework syntax
- Missing resource files
- Missing or ambiguous keywords
- Incorrect keyword arguments
- Broken test setup and teardown references

### Non-browser runtime validation

Utility tests run normally in CI. They validate Robot Framework control flow, list operations, and tag handling without external network dependencies.

### Browser validation

Browser suites run locally or in a browser-enabled environment. They cover login,
form submission, alerts, windows, tables, sorting, timeout behavior, and a
Sauce Demo purchase flow.

The Sauce Demo suite validates visible/enabled controls, exact product lookup,
cart state, checkout form values, order summary values, and order completion.
Sauce Demo has no search field, checkbox control, or invoice date field, so
those controls are intentionally not fabricated or asserted.

## Maintainability

- Tests describe user intent and business behavior.
- Page objects own locators and UI mechanics.
- Shared keyword resources own browser lifecycle behavior.
- Variable resources own URLs and test data.
- Locators are centralized and reusable.
- Test setup and teardown are declared at suite level.

## Reliability

- Explicit SeleniumLibrary waits are preferred over fixed sleeps.
- Browser cleanup is performed after every test.
- Timeout configuration is centralized.
- Browser selection is overridable through Robot Framework variables.

## CI Boundary

CI performs deterministic validation and runtime utility checks. Live browser execution is intentionally separated because public demo sites may be unavailable or changed by third parties.

GitHub Actions CI/CD runs every Robot Framework suite in headless Chrome, publishes Robot Framework output and Allure results as workflow artifacts, and deploys the Allure HTML report to GitHub Pages on a master push or manual workflow run. Complete-suite failures remain visible in the report and job status.

## Future Enhancements

- Add a headless browser smoke suite for CI
- Add screenshot capture on failure
- Add test data variants for negative and validation scenarios
- Add retry policy only for known transient infrastructure failures
