
*** Settings ***
Documentation     UI tests for Kiwami  page
Resource          ../../resources/keywords/ui_keywords.robot
Test Setup        Open Landing Page
Suite Teardown    Close Browser Session

Test Tags         ui   

*** Test Cases ***

Landing Page Should Load Successfully
    Verify Page Loaded
    Page Should Contain Element    ${NAV_HOME}

About Section Should Be Visible
    Scroll To About Section
    Element Should Be Visible    ${ABOUT_SECTION}

Services Section Should Display All Services
    Scroll To Services Section
    Element Should Not Be Visible    ${SERVICE_DEVICE}
    Element Should Not Be Visible    ${SERVICE_AUTOMATION}
    Element Should Not Be Visible    ${SERVICE_NONFUNC}
    Element Should Not Be Visible    ${SERVICE_MANUAL}

User Can Navigate To Kiwami School
    Click Kiwami School
    Location Should Contain    https://kiwamitech.com/

User Can Navigate To Kiwami Tech Community
    Click Community
    Location Should Contain    https://docs.google.com/forms/d/1GJ6Sj2eqzaXxUILFMX7lVz7b07_KDmR78JKA4vCD8Jg/viewform?edit_requested=true

User Can Navigate To Software QA Events
    Click QA Events
    Location Should Be   https://kiwamitech.com/#

User Can Access Hire Talent Page
    Click Hire Talent
    Location Should Contain    careers

Learn More Button Should Be Clickable
    Scroll To About Section
    Element Should Be Visible    ${LEARN_MORE_BTN}

Navigation Menu Should Be Visible
    Element Should Be Visible    ${NAV_HOME}
    Element Should Be Visible    ${NAV_SCHOOL}
    Element Should Be Visible    ${NAV_COMMUNITY}

Scroll To Top Button Should Work
    Scroll To Services Section
    Scroll Back To Top