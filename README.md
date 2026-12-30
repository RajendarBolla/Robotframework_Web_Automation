# Robot Framework Web Automation

[![Robot Framework CI](https://github.com/RajendarBolla/Robotframework_Web_Automation/actions/workflows/ci.yml/badge.svg)](https://github.com/RajendarBolla/Robotframework_Web_Automation/actions/workflows/ci.yml)

Maintainable browser automation with Robot Framework, SeleniumLibrary, and the Page Object Model.

> **Portfolio owner:** Rajendar Bolla  
> **GitHub:** [github.com/RajendarBolla](https://github.com/RajendarBolla)

## What This Project Demonstrates

- Page Object Model separation between test intent and browser implementation
- Reusable browser lifecycle, explicit waits, locators, and page-level keywords
- Centralized URLs, credentials, browser, and timeout configuration
- Test setup/teardown for reliable browser cleanup
- Robot Framework dry-run validation in CI
- Runtime validation of non-browser utility tests
- Generated Robot Framework HTML reports and XML output
- Clear project structure that supports team growth and long-term maintenance

## Test Coverage

| Area | Test cases | Skills demonstrated |
|---|---:|---|
| OrangeHRM login | 4 | Page navigation, form entry, login validation, reusable arguments |
| Facebook signup | 1 | Complex form, list selection, radio button, submit flow |
| Alerts | 1 | Browser alert handling |
| Tabbed windows | 1 | Window switching and new-page interaction |
| Book table | 1 | Element counts, table row/column/cell assertions |
| Table sorting | 1 | Table interaction and row validation |
| nopCommerce | 1 | Selenium timeout configuration |
| Utility scenarios | 3 | List sorting, loop control, Robot Framework tags |
| Sauce Demo | 6 | Login, product lookup, cart, checkout, order placement, invoice summary validation |
| **Total** | **19** | |

The live tests use public demo applications. Their availability and UI can change independently of this repository.

## Architecture

```text
tests/                         Test suites and test intent
resources/
  page_objects/                Page locators and business-level page keywords
  keywords/                    Shared browser lifecycle and Selenium keywords
  variables/                  URLs, credentials, browser, and timeout settings
.github/workflows/ci.yml       GitHub Actions CI/CD and Allure report delivery
requirements.txt               Reproducible Python dependencies
```

The framework follows one direction:

```text
Test case -> Page object -> Shared keyword resource -> SeleniumLibrary
```

Tests do not contain raw locators or direct Selenium browser setup. Page objects own locators and expose business-focused keywords, while shared keywords own browser lifecycle behavior.

## Quick Start

### 1. Create a virtual environment

```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
```

### 2. Install dependencies

```powershell
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
```

### 3. Validate the complete project without opening browsers

```powershell
python -m robot --dryrun --outputdir results tests
```

### 4. Run non-browser utility tests

```powershell
python -m robot --outputdir results tests\utility_tests.robot
```

### 5. Run the browser suite

```powershell
python -m robot --outputdir results tests
```

Run in headless Chrome:

```powershell
python -m robot --variable BROWSER:headlesschrome --outputdir results tests
```

Run one suite:

```powershell
python -m robot --outputdir results tests\orange_hrm_login_tests.robot
```

Run the Sauce Demo flow:

```powershell
python -m robot --outputdir results tests\sauce_demo_tests.robot
```

## Continuous Integration

The GitHub Actions workflow:

1. Uses Python 3.12
2. Installs pinned dependencies
3. Runs a complete Robot Framework dry-run
4. Runs the non-browser utility suite
5. Uploads Robot Framework reports as build artifacts

CI validates framework syntax and keyword resolution without depending on live demo websites. Browser suites remain available for local or dedicated browser environments.

### GitHub Actions CI/CD architecture

```mermaid
flowchart LR
    Trigger["Master push / PR / manual"] --> Validate["Validate job"]
    Validate --> DryRun["Dry-run all suites"]
    Validate --> Complete["Run complete suite in headless Chrome"]
    Complete --> Listener["Allure Robot Framework listener"]
    Listener --> Results["Allure results"]
    Results --> CLI["Allure CLI HTML generation"]
    CLI --> Artifact["GitHub Actions artifact"]
    CLI --> Pages["GitHub Pages deployment"]
    Master["Master push / manual only"] --> Pages
```

The GitHub Actions workflow has two jobs:

1. **validate** uses Python 3.12, installs pinned dependencies, dry-runs every suite, runs every suite in headless Chrome, and generates Allure HTML.
2. **deploy-report** runs on a master push or manual dispatch, downloads the validated Allure report artifact, and deploys it to GitHub Pages.

Pull requests run validation and report generation but do not deploy. A master push or manual dispatch runs the complete suite and deploys the report to GitHub Pages. Public demo applications can be unavailable or change independently, so complete-suite failures remain visible in the Allure report and job status.

To make the Allure report URL visible:

1. Open the repository on GitHub.
2. Go to **Settings > Pages**.
3. Set **Source** to **GitHub Actions**.
4. Run the workflow from the **Actions** tab, or push to `master`.
5. Open the successful **Deploy Allure report to GitHub Pages** job and use its `github-pages` environment URL.

The pipeline architecture follows:

```text
GitHub trigger -> Python setup -> dependency install -> validation/test
             -> Allure results -> Allure HTML -> build artifact
```

## Engineering Decisions

- **Page Object Model:** Keeps locators and UI mechanics out of test cases.
- **Shared browser resource:** Centralizes setup, timeout, and cleanup behavior.
- **Explicit waits:** Replaces fixed sleeps with SeleniumLibrary wait keywords.
- **Central configuration:** Makes environment changes low-risk and reviewable.
- **Pinned dependencies:** Gives repeatable installs and CI behavior.
- **Dry-run CI:** Catches missing resources, invalid keywords, and parsing errors on every push.
- **Test setup/teardown:** Ensures browser cleanup after every test.
- **Sauce Demo flow:** Covers login, product lookup, cart, checkout, order placement, and order summary validation.

Sauce Demo does not expose a search field, checkbox control, or invoice date field.
The suite therefore validates product lookup by exact name, enabled/visible UI state,
and the order summary values that are available on the site.

## Project Status and Scope

This is a portfolio framework, not a production application. It intentionally uses public demo sites to demonstrate browser automation patterns. Live tests can fail when third-party sites change, become unavailable, or block automation.

For detailed test design principles, see [TEST_STRATEGY.md](docs/TEST_STRATEGY.md).
