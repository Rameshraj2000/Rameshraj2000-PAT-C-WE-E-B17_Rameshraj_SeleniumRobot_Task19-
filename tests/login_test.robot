*** Settings ***
Resource    ../resources/keywords.robot
Resource    ../variables/variables.robot

*** Test Cases ***

Verify Login Functionality
    [Documentation]    End-to-end test to validate login and logout functionality
    Open Browser To Login Page
    Login To Application
    Verify Login Successful
    Logout From Application