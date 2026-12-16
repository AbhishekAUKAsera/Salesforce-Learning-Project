public class currencyConverter 
{
    Public static decimal CurrencyconverterfromEUROtoINR(decimal eur)
    {
        decimal inr = 0.0;
        Http h = new Http(); //Without this method API callout cannot be made.
        HttpRequest req = new HttpRequest(); //All the information which is send to external system through apex callouts is stored
        //in HttpRequest object.

        req.setEndPoint('https://api.exchangeratesapi.io/latest'); //address of an external system api.
        req.setMethod('GET'); //to get some info from external system we will use get method 
        //to send some info to external system we will use post method.

        HttpResponse res= h.send(req); //these lines make the apex callouts, req is send by using send method in request 

        Map<String, Object> JsonBody = (Map<string, Object>)JSON.deserializeUntyped(res.getBody());
        System.debug(JsonBody);

        Map<String, Object> rates = (Map<String, Object>)JsonBody.get('rates');
        decimal conversionrate = (decimal)rates.get('INR');

        inr = eur * conversionrate;
        System.debug(inr);

        return inr;
    }
    
}