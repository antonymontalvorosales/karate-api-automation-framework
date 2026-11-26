Feature: Validar Autenticación

  @HappyPath @validar_auth
  Scenario: Validar autenticación usando un token válido
    * def crear_token = call read('classpath:features/auth/post_create_token.feature')
    Given url baseUrl + '/v1/auth/me'
    And header Authorization = 'Bearer ' + crear_token.token
    When method get
    Then status 200
    And match response.data == '#notnull'

  @UnHappyPath @validar_auth
  Scenario Outline: Validar autenticación usando un token inválido
    Given url baseUrl + '/v1/auth/me'
    And header Authorization = 'Bearer ' + token_invalido
    When method get
    Then status 401
    And match response.error.code == 'UNAUTHORIZED'
    And match response.error.message == 'Missing or invalid Bearer token. Obtain one from POST /api/v1/auth/login.'
    @env=cert
    Examples:
      | token_invalido                         |
      | 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9' |
      | ' '                                    |

