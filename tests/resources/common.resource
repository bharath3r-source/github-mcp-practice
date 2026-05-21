*** Settings ***
Library    SeleniumLibrary
Library    ../libs/driver_manager.py

*** Variables ***
${BASE_URL}    https://rahulshettyacademy.com

*** Keywords ***
Prepare Browser
    Install ChromeDriver
    Open Browser    ${BASE_URL}    Chrome
    Maximize Browser Window

Close Browser
    Close All Browsers
