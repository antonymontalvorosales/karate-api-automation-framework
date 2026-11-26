# Karate REST API Testing

Proyecto de pruebas de API REST con [Karate](https://github.com/karatelabs/karate) y JUnit 5. Las pruebas validan la autenticación contra el servicio de QA de Automation Labs.

## Requisitos

- Java 21
- Maven 3.8 o posterior
- Acceso al servicio de API configurado para las pruebas


## Ejecutar las pruebas

```powershell
mvn test
```

El ambiente predeterminado es `cert` y utiliza el endpoint QA. Para usar desarrollo:

```powershell
mvn test -Dkarate.env=cert
```

Para filtrar por una etiqueta Karate:

```powershell
mvn test -Dkarate.env=cert -Dkarate.options="--tags @HappyPath"
```

Los reportes HTML se generan en `target/karate-reports/`; esta carpeta está excluida de Git.

## Estructura

```text
src/test/java/
├── com/automation/TestRunner.java
├── features/auth/
│   ├── get_validar_auth.feature
│   └── post_create_token.feature
├── req/auth/request_body.json
├── karate-config.js
└── logback-test.xml
```
