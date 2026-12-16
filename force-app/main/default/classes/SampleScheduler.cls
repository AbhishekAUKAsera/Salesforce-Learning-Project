Global class SampleScheduler implements Schedulable {
    
    global void Execute(SchedulableContext sc){
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndPoint('https://th-apex-http-callout.herokuapp.com/animals');
        request.setMethod('GET');
        HttpResponse response = new HttpResponse();
        
        if(response.getStatusCode() == 200){
            Map<String, Object> results = (Map<String, object>)JSON.deserializeUntyped(response.getBody());
            List<Object> animals = (List<Object>)results.get('animals');
            System.debug('Received the following animals:');
            for (Object animal: animals) {
                System.debug(animal);
            }
        }
        
    }

}