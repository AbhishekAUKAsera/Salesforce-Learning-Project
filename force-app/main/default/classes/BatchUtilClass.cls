public class BatchUtilClass {
   /*
    * @future(callout=true) — runs asynchronously in a separate transaction, which also permits an HTTP callout (callouts aren't allowed everywhere, e.g. inside triggers).
    */ 
    @future(callout=true)
    public static void futureMethodSample(){
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://th-apex-http-callout.herokuapp.com/animals');
        request.setMethod('GET');
        HttpResponse response = http.send(request);

        if (response.getStatusCode() == 200) {
            Map<String, Object> results = (Map<String, Object>) JSON.deserializeUntyped(response.getBody());
            List<Object> animals = (List<Object>) results.get('animals');
            System.debug('Received the following animals:');
            for (Object animal: animals) {
                System.debug(animal);
            }
        }
    }
    /*
     * This class has no wrapper class for the animals response, and it only needs to dig out one simple list for debugging. deserializeUntyped 
     * lets it parse any JSON into generic collections without modelling the structure first — that's why line 12 casts to Map<String, Object> 
     * and then pulls out results.get('animals') manually.
     * 
     * Why JSON.deserializeUntyped, not JSON.deserialize?
																	JSON.deserialize(body, Type.class)				JSON.deserializeUntyped(body)
Needs a predefined Apex wrapper class matching the JSON keys/types					Yes										No
Returns																Strongly-typed object (wrapper.animals)			Generic Map<String,Object> / List<Object> / primitives
Best for														Known, fixed schema used repeatedly in production	Unknown/variable schema, one-off parsing, generic utilities
     */

}