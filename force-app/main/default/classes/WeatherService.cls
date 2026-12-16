public class WeatherService {
    public static String getWeather(String city){
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndPoint('https://api.example.weather.com');
        request.setMethod('GET');
        HttpResponse response = new HttpResponse();
        return response.getBody();
    }
}