*** Settings ***
# SeleniumLibrary provides all web automation keywords like
# Open Browser, Click Element, Input Text, etc.
Library    SeleniumLibrary

# Importing reusable variables like URL, browser, credentials
Resource   ../variables/variables.robot


*** Keywords ***

# ---------------------------------------------------------
# Keyword: Open Browser To Application
# Purpose : Launches the browser and navigates to the AUT
# ---------------------------------------------------------
Open Browser To Application
    # Opens the specified browser and navigates to the application URL
    Open Browser    ${URL}    ${BROWSER}

    # Maximizes browser window for better element visibility
    Maximize Browser Window

    # Adds implicit wait to handle minor synchronization issues
    Set Selenium Implicit Wait    5s


# ---------------------------------------------------------
# Keyword: Login To Application
# Purpose : Performs login using valid credentials
# ---------------------------------------------------------
Login To Application
    # Enters username into username input field
    Input Text    id=username    ${USERNAME}

    # Enters password into password input field
    Input Password    id=password    ${PASSWORD}

    # Clicks the login/submit button
    Click Button    xpath=//button[@type='submit']


# ---------------------------------------------------------
# Keyword: Verify Login Successful
# Purpose : Validates successful authentication
# Logic   : Checks for presence of Logout button
# ---------------------------------------------------------
Verify Login Successful
    # Waits until logout button is visible after successful login
    # If not found within timeout, test will fail
    Wait Until Element Is Visible    id=logout    10s


# ---------------------------------------------------------
# Keyword: Logout From Application
# Purpose : Logs user out and closes browser
# ---------------------------------------------------------
Logout From Application
    # Clicks logout button
    Click Element    id=logout

    # Closes all browser instances
    Close Browser