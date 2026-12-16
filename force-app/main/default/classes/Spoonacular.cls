public class Spoonacular {
    private static final String SPOONACULAR_API = 'https://api.spoonacular.com';
    private static final String API_KEY = '1a9b0a3af7643c6be8357431dd80c93';
    
    public static void getRandomReceipe(){
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint(SPOONACULAR_API+'/recipes/random?apiKey='+API_KEY);
        request.setMethod('GET');
        
        HttpResponse response = new HttpResponse();
        System.debug('response code ' + response.getStatusCode());
        if(response.getStatusCode() == 200){
            System.debug('response ' + response.getBody()); 
        }
    }
    public static void getReceipeByReceipeId(String receipeId){
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint(SPOONACULAR_API+'/recipes/'+receipeId+'/information?apikey='+API_KEY);	
        //https://api.spoonacular.com/recipes/{id}/information
        request.setMethod('GET');
        HttpResponse response = new HttpResponse();
        System.debug('response code ' + response.getStatusCode());
        if(response.getStatusCode() == 200){
            System.debug('response ' + response.getBody()); 
        }
    }
    public static string getReceipeByIngredient(String ingredients){
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint(SPOONACULAR_API+'/recipes/findByIngredients?apikey='+API_KEY+'&ingredients='+ingredients);	
        request.setMethod('GET');
        HttpResponse response = http.send(request);
        System.debug('response code ' + response.getStatusCode());
        if(response.getStatusCode() == 200){
            System.debug('response ' + response.getBody()); 
        }
        return '';
    }
}