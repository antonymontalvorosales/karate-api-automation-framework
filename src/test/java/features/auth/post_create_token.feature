Feature: Generar token de acceso

  Background:
    * url baseUrl
    * header Content-Type = 'application/json'
    * header Accept = 'application/json'

  @Smock @auth
  Scenario: Generar token de acceso usando un archivo JSON externo
    * def credentials = read('classpath:req/auth/request_body.json')

    Given path 'v1', 'auth', 'login'
    And request credentials
    When method POST
    Then status 200
    And match response.data.accessToken == '#string'
    * def token = response.data.accessToken