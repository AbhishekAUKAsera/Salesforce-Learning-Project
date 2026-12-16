public with sharing class PokemonClass {
  @AuraEnabled
  public static List<Pokemon__c> getPokemons(String searchKey) {
    if (searchKey != '') {
      String key = '%' + searchKey + '%';
      List<Pokemon__c> pokemonSearchList = [
        SELECT
          Id,
          Name,
          Height__c,
          Weight__c,
          Location__c,
          Pokemon_Image_URL__c,
          Trainer__r.FirstName
        FROM Pokemon__c
        WHERE Name LIKE :key
      ];

      if (!pokemonSearchList.isEmpty()) {
        return pokemonSearchList;
      }
      return NULL;
    } else {
      List<Pokemon__c> pokemonList = [
        SELECT
          Id,
          Name,
          Height__c,
          Weight__c,
          Location__c,
          Pokemon_Image_URL__c,
          Trainer__r.FirstName
        FROM Pokemon__c
      ];

      if (!pokemonList.isEmpty()) {
        return pokemonList;
      }
      return NULL;
    }
  }
}