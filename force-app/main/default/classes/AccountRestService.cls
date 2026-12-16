//SOURCE ORG:
@RestResource(urlMapping='/displayAccounts')
global class AccountRestService {
    global static List<Account> doget(){
        List<Account> result = [Select id, Name,  phone, Website from Account Limit 100];
        System.debug('RESULT: ' + result);
        return result;
    }
}