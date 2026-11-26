function fn() {
  var env = String(karate.env || 'cert').trim().toLowerCase();
  karate.log('El ambiente de ejecución actual es:', env);

  var config = {
    env: env,
    baseUrl: ''
  };

  if (env == 'cert' || env == 'qa') {
    config.baseUrl = 'https://api.qaautomationlabs.com';
  } else if (env == 'dev') {
    config.baseUrl = 'https://dev-api.qaautomationlabs.com';
  } else {
    throw new Error("Ambiente no soportado: '" + env + "'. Usa 'cert', 'qa' o 'dev'.");
  }

  config.myGlobalVar = {
    requestId: java.util.UUID.randomUUID().toString()
  };

  karate.configure('connectTimeout', 5000);
  karate.configure('readTimeout', 5000);

  return config;
}