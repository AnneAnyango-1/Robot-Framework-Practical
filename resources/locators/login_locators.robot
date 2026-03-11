*** Variables ***
${NAV_HOME}              //a[text()='Home']
${NAV_SCHOOL}            //a[text()='Kiwami School']
${NAV_COMMUNITY}       //a[text()='Kiwami Tech Community']
${NAV_EVENTS}           //span[text()='Software QA Events']
${USERNAME_FIELD}       id=username
${PASSWORD_FIELD}       id=password
${LOGIN_BUTTON}         id=login
${ABOUT_SECTION}         //h2[text()='About Us']
${SERVICES_SECTION}     //*[@id="navbar"]/ul/li[4]/a/span
${SERVICE_DEVICE}       //*[@id="services"]/div/div[2]/div[1]/div/h4/a
${SERVICE_AUTOMATION}   //*[@id="services"]/div/div[2]/div[2]/div/h4/a
${SERVICE_NONFUNC}      //*[@id="services"]/div/div[2]/div[3]/div/h4/a
${SERVICE_MANUAL}       //*[@id="services"]/div/div[2]/div[4]/div/h4/a
${HIRE_TALENT_BTN}      //*[@id="navbar"]/ul/li[7]/a
${LEARN_MORE_BTN}       //*[@id="about"]/div/div[2]/div[2]/a
${SCROLL_TOP_BTN}       //*[@id="header"]