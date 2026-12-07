/**
 * @description Test class for WeatherMapService.
 *
 *              Validates the HTTP callout to the OpenWeatherMap Weather Map API using
 *              the HttpCalloutMock interface, so no real network call is made.
 *
 *              Scenarios covered:
 *              1. Successful callout with a valid 200 JSON response -> fields parsed correctly.
 *              2. City not found (HTTP 404) -> success = false, errorMessage set.
 *              3. Blank city name -> no callout is made, success = false.
 *              4. API key not configured -> success = false without making a callout.
 *              5. Verify the request endpoint/method/headers are correct.
 */
@IsTest
public with sharing class WeatherMapServiceTest {

    // -----------------------------------------------------------------------------
    // HttpCalloutMock implementation
    // -----------------------------------------------------------------------------
    private class WeatherCalloutMock implements HttpCalloutMock {
        private final Integer statusCode;
        private final String body;
        private final String status;

        // Captured request details for assertion
        public String capturedEndpoint;
        public String capturedMethod;
        public String capturedAcceptHeader;

        public WeatherCalloutMock(Integer statusCode, String body, String status) {
            this.statusCode = statusCode;
            this.body = body;
            this.status = status;
        }

        public HttpResponse respond(HttpRequest request) {
            this.capturedEndpoint = request.getEndpoint();
            this.capturedMethod = request.getMethod();
            this.capturedAcceptHeader = request.getHeader('Accept');

            HttpResponse response = new HttpResponse();
            response.setStatusCode(this.statusCode);
            response.setBody(this.body);
            response.setStatus(this.status);
            return response;
        }
    }

    // -----------------------------------------------------------------------------
    // Test data
    // -----------------------------------------------------------------------------
    private static final String SUCCESS_JSON = '' +
        '{' +
        '  "coord": {"lon": -0.13, "lat": 51.51},' +
        '  "weather": [{"id": 300, "main": "Drizzle", "description": "light intensity drizzle", "icon": "09d"}],' +
        '  "base": "stations",' +
        '  "main": {' +
        '    "temp": 280.32,' +
        '    "feels_like": 279.29,' +
        '    "temp_min": 279.15,' +
        '    "temp_max": 281.15,' +
        '    "pressure": 1012,' +
        '    "humidity": 81' +
        '  },' +
        '  "visibility": 10000,' +
        '  "wind": {"speed": 4.1, "deg": 80},' +
        '  "clouds": {"all": 90},' +
        '  "dt": 1485789600,' +
        '  "sys": {"type": 1, "id": 5091, "country": "GB", "sunrise": 1485762037, "sunset": 1485794875},' +
        '  "timezone": 0,' +
        '  "id": 2643743,' +
        '  "name": "London",' +
        '  "cod": 200' +
        '}';

    private static final String CITY_NOT_FOUND_JSON = '{"cod":"404","message":"city not found"}';

    private static final String FAKE_API_KEY = 'b3bb6bcecb838f9947732ccd6a8072e7';

    // -----------------------------------------------------------------------------
    // Tests
    // -----------------------------------------------------------------------------
    @IsTest
    static void testGetWeatherByCity_Success() {
        // Arrange: configure fake API key and mock the callout
        WeatherMapService.setOpenWeatherAppId(FAKE_API_KEY);

        WeatherCalloutMock mock = new WeatherCalloutMock(200, SUCCESS_JSON, 'OK');
        Test.setMock(HttpCalloutMock.class, mock);

        Test.startTest();
        WeatherMapService.WeatherResponse result = WeatherMapService.getWeatherByCity('London');
        Test.stopTest();

        // Assert: HTTP request details
        System.assertEquals('GET', mock.capturedMethod, 'Expected GET method');
        System.assert(
            mock.capturedEndpoint.contains('https://api.openweathermap.org/data/2.5/weather?q=London'),
            'Expected endpoint to contain city and direct URL. Actual: ' + mock.capturedEndpoint);
        System.assert(
            mock.capturedEndpoint.contains('units=metric'),
            'Expected units=metric in endpoint. Actual: ' + mock.capturedEndpoint);
        System.assertEquals('application/json', mock.capturedAcceptHeader, 'Expected Accept header');

        // Assert: response parsed correctly
        System.assertNotEquals(null, result, 'Result should not be null');
        System.assertEquals(true, result.success, 'Expected successful response');
        System.assertEquals(null, result.errorMessage, 'Expected no error message');
        System.assertEquals('London', result.cityName, 'City name mismatch');
        System.assertEquals('GB', result.country, 'Country mismatch');
        System.assertEquals(280.32, result.temperature, 'Temperature mismatch');
        System.assertEquals(279.29, result.feelsLike, 'Feels like mismatch');
        System.assertEquals(81, result.humidity, 'Humidity mismatch');
        System.assertEquals(1012, result.pressure, 'Pressure mismatch');
        System.assertEquals('Drizzle', result.weatherMain, 'Weather main mismatch');
        System.assertEquals('light intensity drizzle', result.weatherDescription, 'Weather description mismatch');
        System.assertEquals('09d', result.weatherIcon, 'Weather icon mismatch');
        System.assertEquals(4.1, result.windSpeed, 'Wind speed mismatch');
        System.assertEquals(80, result.windDeg, 'Wind deg mismatch');
        System.assertEquals(1485762037, result.sunrise, 'Sunrise mismatch');
        System.assertEquals(1485794875, result.sunset, 'Sunset mismatch');
        System.assertEquals(1485789600, result.observationTime, 'Observation time mismatch');
        System.assertEquals(200, result.code, 'Response code mismatch');
    }

    @IsTest
    static void testGetWeatherByCity_CityNotFound() {
        // Arrange
        WeatherMapService.setOpenWeatherAppId(FAKE_API_KEY);

        WeatherCalloutMock mock = new WeatherCalloutMock(404, CITY_NOT_FOUND_JSON, 'Not Found');
        Test.setMock(HttpCalloutMock.class, mock);

        Test.startTest();
        WeatherMapService.WeatherResponse result = WeatherMapService.getWeatherByCity('NowhereCity');
        Test.stopTest();

        // Assert
        System.assertNotEquals(null, result);
        System.assertEquals(false, result.success, 'Expected failure for city not found');
        System.assertNotEquals(null, result.errorMessage, 'Expected an error message');
        System.assert(
            result.errorMessage.contains('HTTP 404'),
            'Expected error message to mention HTTP 404. Actual: ' + result.errorMessage);
    }

    @IsTest
    static void testGetWeatherByCity_BlankCity_MakesNoCallout() {
        // Arrange: set a valid key but do NOT set a mock (callout must not happen)
        WeatherMapService.setOpenWeatherAppId(FAKE_API_KEY);

        Test.startTest();
        WeatherMapService.WeatherResponse result = WeatherMapService.getWeatherByCity('');
        Test.stopTest();

        // Assert: no callout made, graceful failure
        System.assertEquals(false, result.success, 'Expected failure for blank city');
        System.assert(
            result.errorMessage.contains('City name is required'),
            'Expected required-city error. Actual: ' + result.errorMessage);
    }

    @IsTest
    static void testGetWeatherByCity_ApiKeyNotConfigured_MakesNoCallout() {
        // Arrange: leave the placeholder key, no mock set
        WeatherMapService.setOpenWeatherAppId('REPLACE_WITH_YOUR_OPENWEATHERMAP_API_KEY');

        Test.startTest();
        WeatherMapService.WeatherResponse result = WeatherMapService.getWeatherByCity('London');
        Test.stopTest();

        // Assert: no callout made, graceful failure
        System.assertEquals(false, result.success, 'Expected failure when API key not configured');
        System.assert(
            result.errorMessage.contains('API key is not configured'),
            'Expected API-key error. Actual: ' + result.errorMessage);
    }

    @IsTest
    static void testGetWeatherByCity_NullCity_MakesNoCallout() {
        // Arrange: leave the placeholder key, no mock set
        WeatherMapService.setOpenWeatherAppId('REPLACE_WITH_YOUR_OPENWEATHERMAP_API_KEY');

        Test.startTest();
        WeatherMapService.WeatherResponse result = WeatherMapService.getWeatherByCity(null);
        Test.stopTest();

        // Assert
        System.assertEquals(false, result.success, 'Expected failure for null city');
        System.assert(
            result.errorMessage.contains('City name is required'),
            'Expected required-city error. Actual: ' + result.errorMessage);
    }
}
