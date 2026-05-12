*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${LOGO_PETZ_NAVBAR}    xpath://img[@data-testid='petz-logo']

*** Keywords ***
Acessar ao E-commerce
    [Arguments]    ${URL}
    Go To    ${URL}

Validar Pagina Inicial do E-commerce
    Wait Until Element Is Visible    ${LOGO_PETZ_NAVBAR}
    Title Should Be    Pet shop Petz: Tudo que seu pet precisa
