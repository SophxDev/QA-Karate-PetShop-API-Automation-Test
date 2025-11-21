function fn(){

    //Allure On
    karate.configure('report', { showLog: true, showAllure: true});
    karate.configure('retry', {count: 3, interval: 2000});

    var config = {};

    //Base URL
    config.baseUrl = 'https://petstore.swagger.io/v2';


    //Headers globales opcionales
    karate.configure('headers', { 'Content-Type': 'application/json' });

    // Tiempo de espera general para requests
    karate.configure('connectTimeout', 10000);
    karate.configure('readTimeout', 10000);

    // Activar logs (util en debugging)
    karate.configure('logPrettyRequest', true);
    karate.configure('logPrettyResponse', true);

    // Configuración por entorno (por si luego se quiere usar en staging/dev/prod)
      var env = karate.env || 'dev';
      config.env = env;

      if (env === 'dev') {
        config.baseUrl = 'https://petstore.swagger.io/v2';
      }
      else if (env === 'e2e') {
          // customize e2e
      }

      return config;

    /*
    var env = karate.env || 'dev';
      config.env = env;

      if (env === 'dev') {
        config.baseUrl = 'https://dev.mi-api.com';
        config.username = 'dev-user';
        config.password = 'dev-pass';
      } else if (env === 'qa') {
        config.baseUrl = 'https://qa.mi-api.com';
        config.username = 'qa-user';
        config.password = 'qa-pass';
      } else if (env === 'e2e') {
        config.baseUrl = 'https://e2e.mi-api.com';
      } else if (env === 'prod') {
        config.baseUrl = 'https://api.mi-app.com';
      }
    */


    /* Luego en el feature:

    * url baseUrl
    * print 'Entorno:', env*/
}