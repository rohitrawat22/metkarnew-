class ApiKeys {
  static const ENV_DEV = 'test_apis_dev';
  static const ENV_PRO = 'https://test.pearl-developer.com';

  //TODO: Make sure to use production url when publish the app
  static String env = /*Helper.isTester ? ENV_DEV :*/ ENV_PRO;

  static String get baseUrl => "https://metkart-backend-new.onrender.com";
}
