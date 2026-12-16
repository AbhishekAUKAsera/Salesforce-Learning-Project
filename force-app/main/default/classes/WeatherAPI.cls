public With Sharing class WeatherAPI {
    @AuraEnabled
    public static String getWeather(String City){
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        req.setEndpoint('callout:WeatherAPI/current.json?q=' + City);
        req.setMethod('GET');
        httpResponse res = http.send(req);
        system.debug('RESPONSE ' + res.getBody());
        return res.getBody();
    }

}