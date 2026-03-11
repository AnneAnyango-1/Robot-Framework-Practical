*** Settings ***
Library    AppiumLibrary
Resource   ../locators/mobile_locators.robot
Resource   ../variables/mobile_variables.robot

*** Keywords ***
Open App
    [Documentation]    Launch the app and handle system pop-ups
    Open Application    http://127.0.0.1:4723
        ...    platformName=${PLATFORM_NAME}
        ...    deviceName=${DEVICE_NAME}
        ...    app=${APP}
        ...    appPackage=${APP_PACKAGE}
        ...    appActivity=${APP_ACTIVITY}
        ...    automationName=${AUTOMATION_NAME}
          ...  autoGrantPermissions=true
...            noReset=true
    Handle Notifications

Close App
    [Documentation]    Close the app
    Close Application

Login With Valid Credentials
    [Documentation]    Login using correct username and password
    Input Text    ${USERNAME_FIELD}    ${USERNAME}
    Input Text    ${PASSWORD_FIELD}    ${PASSWORD}
    Click Element    ${LOGIN_BUTTON}

Login With Invalid Password
    [Documentation]    Attempt login with correct username and wrong password
    Input Text    ${USERNAME_FIELD}    ${USERNAME}
    Input Text    ${PASSWORD_FIELD}    ${INVALID_PASSWORD}
    Click Element    ${LOGIN_BUTTON}

Login With Invalid Username
    [Documentation]    Attempt login with invalid username
    Input Text    ${USERNAME_FIELD}    invaliduser
    Input Text    ${PASSWORD_FIELD}    ${PASSWORD}
    Click Element    ${LOGIN_BUTTON}

Verify Login Successful
    [Documentation]    Wait for home screen to appear after successful login
    Wait Until Element Is Visible    ${HOME_SCREEN}    timeout=10s

Verify Login Failed
    [Documentation]    Wait for error message after failed login
    Wait Until Element Is Visible    ${ERROR_MESSAGE}    timeout=10s

Register With Valid Details
    [Documentation]    Register user with valid username, email, and password
    Input Text    ${USERNAME_FIELD}    ${USERNAME}
    Input Text    ${EMAIL_FIELD}       ${EMAIL}
    Input Text    ${PASSWORD_FIELD}    ${PASSWORD}
    Click Element    ${REGISTER_BUTTON}
    Wait Until Element Is Visible    ${HOME_SCREEN}    timeout=10s

Register With Invalid Email
    [Documentation]    Attempt registration with invalid email
    Input Text    ${USERNAME_FIELD}    ${USERNAME}
    Input Text    ${EMAIL_FIELD}       ${INVALID_EMAIL}
    Input Text    ${PASSWORD_FIELD}    ${PASSWORD}
    Click Element    ${REGISTER_BUTTON}
    Wait Until Element Is Visible    ${ERROR_MESSAGE}    timeout=10s

Open Notifications
    Click Element    ${NOTIFICATIONS_SCREEN}
    Wait Until Element Is Visible    ${NOTIFICATIONS_SCREEN}    timeout=10s

Open Communities
    [Documentation]    Open communities screen
    [Arguments]    ${COMMUNITIES}=
    Click Element    ${COMMUNITIES}
    Wait Until Element Is Visible    ${COMMUNITIES_SCREEN}    timeout=10s

Open Profile
    [Documentation]    Open profile screen
    [Arguments]    ${PROFILE}=
    Click Element    ${PROFILE}
    Wait Until Element Is Visible    ${PROFILE_SCREEN}    timeout=10s

Handle Notifications
    ${status}    ${element}=    Run Keyword And Ignore Error
    ...    Get WebElement    xpath=//android.widget.Button[@text="Allow"]
    Run Keyword If    '${status}' == 'PASS'    Click Element    ${element}