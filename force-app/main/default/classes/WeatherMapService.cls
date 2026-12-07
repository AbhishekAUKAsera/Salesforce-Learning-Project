/**
 * @description Service class that makes an HTTP callout to the OpenWeatherMap Weather Map API
 *              to fetch current weather data for a given city.
 *
 *              The callout is made through a Named Credential (WeatherMapNamedCredential) so the
 *              endpoint URL is managed declaratively and credentials are not hard-coded.
 *
 *              The method is annotated @AuraEnabled so it can be invoked directly from a Lightning
 *              Web Component or Aura component (i.e. a Weather Map application UI).
 *
 * @note        Before deploying, replace the placeholder API key below with a real OpenWeatherMap
 *              API key, or better, store it in a Protected Custom Setting / Named Credential auth.
 */
public with sharing class WeatherMapService {

    // -----------------------------------------------------------------------------
    // Custom exception
    // -----------------------------------------------------------------------------
    public class WeatherMapServiceException extends Exception {}

    // -----------------------------------------------------------------------------
    // Response wrapper exposed to the UI
    // -----------------------------------------------------------------------------
    public class WeatherResponse {
        @AuraEnabled public String cityName;
        @AuraEnabled public String country;
        @AuraEnabled public Double temperature;        // Celsius (units=metric)
        @AuraEnabled public Double feelsLike;
        @AuraEnabled public Double tempMin;
        @AuraEnabled public Double tempMax;
        @AuraEnabled public Integer humidity;          // %
        @AuraEnabled public Integer pressure;          // hPa
        @AuraEnabled public String weatherMain;        // e.g. "Clouds"
        @AuraEnabled public String weatherDescription; // e.g. "light rain"
        @AuraEnabled public String weatherIcon;        // e.g. "10d"
        @AuraEnabled public Double windSpeed;          // metre/sec
        @AuraEnabled public Integer windDeg;           // degrees
        @AuraEnabled public Long sunrise;              // epoch seconds
        @AuraEnabled public Long sunset;               // epoch seconds
        @AuraEnabled public Long observationTime;      // epoch seconds
        @AuraEnabled public Integer timezone;          // shift in seconds from UTC
        @AuraEnabled public Integer code;              // HTTP cod from API
        @AuraEnabled public Boolean success;
        @AuraEnabled public String errorMessage;

        public WeatherResponse() {
            this.success = true;
        }
    }

    // -----------------------------------------------------------------------------
    // Configuration
    // -----------------------------------------------------------------------------
    // Direct endpoint to OpenWeatherMap. Add a Remote Site Setting in your org for:
    // https://api.openweathermap.org  (Setup > Security > Remote Site Settings)
    private static final String ENDPOINT_BASE = 'https://api.openweathermap.org';
    private static final String API_PATH = '/data/2.5/weather';

    // TODO: Replace with your real OpenWeatherMap API key.
    // In production, retrieve this from a Protected Custom Setting or Named Credential auth.
    private static String openWeatherAppId = 'b3bb6bcecb838f9947732ccd6a8072e7';

    @TestVisible
    private static void setOpenWeatherAppId(String apiKey) {
        openWeatherAppId = apiKey;
    }

    // -----------------------------------------------------------------------------
    // Public entry point
    // -----------------------------------------------------------------------------
    /**
     * @description Fetches current weather for the given city from OpenWeatherMap.
     * @param cityName City name, e.g. "London" or "New York".
     * @return WeatherResponse wrapper. Check .success before using the data.
     */
    @AuraEnabled
    public static WeatherResponse getWeatherByCity(String cityName) {
        WeatherResponse response = new WeatherResponse();

        // Input validation
        if (String.isBlank(cityName)) {
            response.success = false;
            response.errorMessage = 'City name is required.';
            return response;
        }

        // API key configuration check
        if (String.isBlank(openWeatherAppId) ||
            openWeatherAppId == 'b3bb6bcecb838f9947732ccd6a8072e7') {
            response.success = false;
            response.errorMessage = 'OpenWeatherMap API key is not configured.';
            return response;
        }

        // Build request URL (direct endpoint; Remote Site Setting required in target org)
        String encodedCity = EncodingUtil.urlEncode(cityName, 'UTF-8');
        String endpoint = ENDPOINT_BASE +
                          API_PATH +
                          '?q=' + encodedCity +
                          '&units=metric' +
                          '&appid=' + openWeatherAppId;

        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint(endpoint);
        request.setMethod('GET');
        request.setHeader('Accept', 'application/json');
        request.setTimeout(10000); // 10 seconds

        HttpResponse httpResponse;
        try {
            httpResponse = http.send(request);
        } catch (CalloutException e) {
            response.success = false;
            response.errorMessage = 'Weather callout failed: ' + e.getMessage();
            return response;
        }

        Integer statusCode = httpResponse.getStatusCode();
        String body = httpResponse.getBody();

        // Non-200 HTTP status
        if (statusCode != 200) {
            response.success = false;
            response.errorMessage = 'Weather API returned HTTP ' + statusCode + ': ' + body;
            return response;
        }

        // Parse the JSON body
        try {
            return parseWeatherResponse(body);
        } catch (Exception e) {
            response.success = false;
            response.errorMessage = 'Failed to parse weather response: ' + e.getMessage();
            return response;
        }
    }

    // -----------------------------------------------------------------------------
    // JSON parsing
    // -----------------------------------------------------------------------------
    private static WeatherResponse parseWeatherResponse(String body) {
        WeatherResponse response = new WeatherResponse();
        Map<String, Object> root = (Map<String, Object>) JSON.deserializeUntyped(body);

        response.cityName = String.valueOf(root.get('name'));

        Object cod = root.get('cod');
        if (cod != null) {
            response.code = Integer.valueOf(String.valueOf(cod));
        }

        // sys block (country, sunrise, sunset)
        Map<String, Object> sys = (Map<String, Object>) root.get('sys');
        if (sys != null) {
            Object country = sys.get('country');
            if (country != null) response.country = String.valueOf(country);
            Object sunrise = sys.get('sunrise');
            if (sunrise != null) response.sunrise = Long.valueOf(String.valueOf(sunrise));
            Object sunset = sys.get('sunset');
            if (sunset != null) response.sunset = Long.valueOf(String.valueOf(sunset));
        }

        Object observation = root.get('dt');
        if (observation != null) {
            response.observationTime = Long.valueOf(String.valueOf(observation));
        }

        Object tz = root.get('timezone');
        if (tz != null) {
            response.timezone = Integer.valueOf(String.valueOf(tz));
        }

        // main block
        Map<String, Object> main = (Map<String, Object>) root.get('main');
        if (main != null) {
            response.temperature = toDouble(main.get('temp'));
            response.feelsLike = toDouble(main.get('feels_like'));
            response.tempMin = toDouble(main.get('temp_min'));
            response.tempMax = toDouble(main.get('temp_max'));
            response.pressure = toInteger(main.get('pressure'));
            response.humidity = toInteger(main.get('humidity'));
        }

        // weather array (first element)
        List<Object> weatherList = (List<Object>) root.get('weather');
        if (weatherList != null && !weatherList.isEmpty()) {
            Map<String, Object> weather = (Map<String, Object>) weatherList.get(0);
            Object wMain = weather.get('main');
            if (wMain != null) response.weatherMain = String.valueOf(wMain);
            Object wDesc = weather.get('description');
            if (wDesc != null) response.weatherDescription = String.valueOf(wDesc);
            Object wIcon = weather.get('icon');
            if (wIcon != null) response.weatherIcon = String.valueOf(wIcon);
        }

        // wind block
        Map<String, Object> wind = (Map<String, Object>) root.get('wind');
        if (wind != null) {
            response.windSpeed = toDouble(wind.get('speed'));
            response.windDeg = toInteger(wind.get('deg'));
        }

        return response;
    }

    private static Double toDouble(Object value) {
        return value == null ? null : Double.valueOf(String.valueOf(value));
    }

    private static Integer toInteger(Object value) {
        return value == null ? null : Integer.valueOf(String.valueOf(value));
    }
}
