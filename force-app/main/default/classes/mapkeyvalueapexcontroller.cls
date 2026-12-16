Public with sharing class mapkeyvalueapexcontroller {

    @AuraEnabled(cacheable=true)
    public static map<String, String> methodName(){
        Map<String, String> mapKeyValueStore = new Map<String, String>();

        mapKeyValueStore.put('Key1', 'STORE1');
        mapKeyValueStore.put('Key2', 'STORE2');
        mapKeyValueStore.put('Key3', 'STORE3');
        mapKeyValueStore.put('Key4', 'STORE4');
        mapKeyValueStore.put('Key5', 'STORE5');

        return mapKeyValueStore;
    }
    public mapkeyvalueapexcontroller() {
    }
}