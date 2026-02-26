*** Settings ***
# Importing reusable business keywords
Resource    ../resources/keywords.robot


*** Test Cases ***

# ---------------------------------------------------------
# Test Case: Verify User Is Able To Login Successfully
# Objective : Validate login functionality with valid credentials
# Steps     :
#   1. Open browser
#   2. Perform login
#   3. Validate login success
#   4. Logout
# ---------------------------------------------------------
Verify User Is Able To Login Successfully
    Open Browser To Application
    Login To Application
    Verify Login Successful
    Logout From Application