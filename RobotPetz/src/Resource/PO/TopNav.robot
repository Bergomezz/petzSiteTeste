*** Settings ***
Library    SeleniumLibrary
Library    FakerLibrary    locale=pt_BR

*** Variables ***
${MENU_HREF}    https://www.petz.com.br/
${AUTOCOMPLETAR_BARRA_BUSCA}    //a[@data-value='racao']

*** Keywords ***
Buscar Produtos
    ${produtos}    Word
    Click Element    id:headerSearch
    Wait Until Element Contains    ${AUTOCOMPLETAR_BARRA_BUSCA}    racao
    Input Text    id:headerSearch    ${produtos}
    Press Key    id:headerSearch    Enter

Navegar Para as Categorias na Head
    [Arguments]    ${endpoint_categoria}    ${texto_validacao}
    Click Link    ${MENU_HREF}${endpoint_categoria}
    Wait Until Page Contains    ${texto_validacao}
    Page Should Contain    ${texto_validacao}

Navegar Para Central de Ajuda
     Wait Until Element Is Visible    class:ds-phone
     Mouse Over    class:ds-phone
     Wait Until Element Is Enabled    xpath://li[@class='ptz-dropdown-option']/a[@class='ptz-dropdown-option-a']
     Click Element    xpath://li[@class='ptz-dropdown-option']/a[@class='ptz-dropdown-option-a']
     Wait Until Element Is Visible    class:custHelp__title
     Element Text Should Be    class:custHelp__title    Bem-vindo ao nosso atendimento

Navegar Para Paginas Lojas
     Wait Until Element Is Visible    class:ds-phone
     Mouse Over    class:ds-phone
     Wait Until Element Is Enabled    xpath://li[@class='ptz-dropdown-option']/a[@data-value='Lojas']
     Click Link    xpath://li[@class='ptz-dropdown-option']/a[@data-value='Lojas']