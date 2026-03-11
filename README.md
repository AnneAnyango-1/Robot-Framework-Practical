# Robot Framework Exam Project

[![Robot Framework](https://img.shields.io/badge/Robot%20Framework-3.0+-red)](https://robotframework.org/)
[![Python](https://img.shields.io/badge/Python-3.8+-blue)](https://www.python.org/)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)

This comprehensive project demonstrates automated testing across multiple platforms using Robot Framework. It includes UI testing with Selenium, API testing with Requests, and mobile testing with Appium, showcasing best practices for test automation.

##  Features

- **UI Testing**: Web application testing using Selenium WebDriver
- **API Testing**: REST API validation with comprehensive CRUD operations
- **Mobile Testing**: Android application testing with Appium
- **Modular Architecture**: Organized keywords, locators, and variables
- **Detailed Reporting**: HTML reports with screenshots and logs
- **Cross-Platform Support**: Windows, macOS, and Linux compatible

##  Prerequisites

Before running the tests, ensure you have the following installed:

- **Python 3.8+**: [Download here](https://www.python.org/downloads/)
- **Node.js**: Required for Appium (mobile testing)
- **Java JDK**: Required for Android development tools
- **Git**: For cloning the repository

### For Mobile Testing (Optional)
- **Android Studio**: For emulator or device testing
- **ADB (Android Debug Bridge)**: Included with Android SDK
- **Appium Server**: `npm install -g appium`
- **UiAutomator2 Driver**: `appium driver install uiautomator2`

## � Libraries Used

This project utilizes the following key libraries and frameworks:

### Core Testing Framework
- **Robot Framework**: Main automation framework for test case execution
- **SeleniumLibrary**: Web browser automation for UI testing
- **RequestsLibrary**: HTTP client for API testing
- **AppiumLibrary**: Mobile application testing for Android/iOS

### Python Dependencies
- **robotframework**: Core framework
- **robotframework-seleniumlibrary**: Web testing
- **robotframework-requests**: API testing
- **robotframework-appiumlibrary**: Mobile testing
- **webdriver-manager**: Automatic browser driver management
- **PyYAML**: YAML file parsing for test data

### Development Tools
- **robocop**: Robot Framework code quality checker
- **Appium**: Mobile automation server
- **UiAutomator2**: Android UI automation driver

##  Installation

1. **Clone the repository**:
   ```bash
   git clone https://github.com/AnneAnyango-1/Robot-Framework-Practical.git
   cd robot-framework-exam
   ```

2. **Create virtual environment** (recommended):
   ```bash
   python -m venv venv
   # On Windows:
   venv\Scripts\activate
   # On macOS/Linux:
   source venv/bin/activate
   ```

3. **Install Python dependencies**:
   ```bash
   pip install -r requirements.txt
   ```

4. **Install mobile testing dependencies** (optional):
   ```bash
   npm install -g appium
   appium driver install uiautomator2
   ```

##  Project Structure

```
robot-framework-exam/
├── tests/                          # Test cases
│   ├── ui/                        # UI test suites
│   │   └── login_test.robot       # Web UI tests
│   ├── api/                       # API test suites
│   │   └── waste_sections.robot   # REST API tests
│   └── mobile/                    # Mobile test suites
│       └── mobile_test.robot      # Android app tests
├── resources/                     # Shared resources
│   ├── keywords/                  # Reusable keywords
│   │   ├── ui_keywords.robot      # UI-specific keywords
│   │   ├── api_keywords.robot     # API-specific keywords
│   │   └── mobile_keywords.robot  # Mobile-specific keywords
│   ├── locators/                  # Element locators
│   │   ├── login_locators.robot   # UI element locators
│   │   └── mobile_locators.robot  # Mobile element locators
│   └── variables/                 # Test variables
│       └── variables.robot        # Environment variables
├── data/                          # Test data files
│   └── test_data.yaml             # Test data in YAML format
├── reports/                       # Test execution reports
│   ├── log.html                   # Detailed execution log
│   ├── output.xml                 # Test results in XML
│   └── report.html                # Summary report
├── results/                       # Additional results
├── requirements.txt               # Python dependencies
└── README.md                      # This file
```

##  Running Tests

### All Tests
```bash
robot -d reports tests
```

### UI Tests Only
```bash
robot -d reports tests/ui
```

### API Tests Only
```bash
robot -d reports tests/api
```

### Mobile Tests Only
**Prerequisites**: Start Appium server and have Android device/emulator connected
```bash
# Terminal 1: Start Appium server
appium --address 127.0.0.1 --port 4723

# Terminal 2: Run mobile tests
robot -d reports tests/mobile
```

### With Specific Browser (UI Tests)
```bash
robot -d reports -v BROWSER:chrome tests/ui
robot -d reports -v BROWSER:firefox tests/ui
```

### Debug Mode
```bash
robot --debug -d reports tests/ui/login_test.robot
```

## 🔧 Configuration

### Environment Variables
Edit `resources/variables/variables.robot` to configure:

- **BASE_URL**: UI application URL (default: https://kiwamitech.com)
- **API_BASE_URL**: API endpoint URL (default: https://jewapropertypro.com)
- **BROWSER**: Default browser for UI tests (chrome/firefox)

### Mobile Configuration
Update `resources/variables/mobile_variables.robot` for your setup:

- **DEVICE_NAME**: Connected device/emulator name
- **APP**: Path to APK file (leave empty for pre-installed apps)
- **APP_PACKAGE**: Android package name
- **APP_ACTIVITY**: Main activity class

##  Test Reports

After execution, view detailed reports in the `reports/` directory:

- **report.html**: Test summary with pass/fail statistics
- **log.html**: Step-by-step execution details with screenshots
- **output.xml**: Machine-readable results for CI/CD integration

##  Troubleshooting

### Common Issues

**UI Tests Failing**:
- Check if the target website is accessible
- Verify browser drivers are installed
- Update element locators if UI has changed

**API Tests Failing**:
- Confirm API endpoints are available
- Check authentication requirements
- Verify request/response formats

**Mobile Tests Failing**:
- Ensure Appium server is running on correct port
- Verify Android device/emulator is connected
- Check app installation and permissions
- Confirm UiAutomator2 driver is installed

**Import Errors**:
- Install missing Python packages: `pip install -r requirements.txt`
- Activate virtual environment if using one

##  Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/new-test-case`
3. Commit changes: `git commit -am 'Add new test case'`
4. Push to branch: `git push origin feature/new-test-case`
5. Submit a Pull Request

### Code Style
- Follow Robot Framework best practices
- Use descriptive test case and keyword names
- Include comments for complex logic
- Run `robocop` for code quality checks

##  License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

##  Support

For questions or issues:
- Open an issue on GitHub
- Check existing issues for similar problems
- Review Robot Framework documentation

##  Useful Links

- [Robot Framework Documentation](https://robotframework.org/)
- [SeleniumLibrary](https://robotframework.org/SeleniumLibrary/)
- [RequestsLibrary](https://github.com/MarketSquare/robotframework-requests)
- [AppiumLibrary](https://github.com/serhatbolsu/robotframework-appiumlibrary)
- [Appium Documentation](https://appium.io/docs/en/2.0/)
=======
# Robot-Framework-Practical
Full-stack automation framework using Robot Framework for UI, API, and Mobile testing.
>>>>>>> d2b1dde9c21c05ad82dd0d486b5cf712e22d4e41
