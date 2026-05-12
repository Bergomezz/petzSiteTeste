*** Settings ***
Library    SeleniumLibrary

*** Keywords ***
Comecar os Testes
    Open Browser    https://google.com    ${BROWSER}
    ...    options=add_argument("--window-size=1920,1080")
    Set Selenium Speed    0.15s

Terminar os Testes
    Close All Browsers