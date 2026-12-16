public interface triggerInterface {
    
    void beforeInsert(List<Sobject> newRecordsList);
    
    void afterInsert(List<Sobject> newRecordsList, Map<Id, sobject> newRecordsMap);
    
    void beforeUpdate(Map<Id, sobject> newRecordsMap, Map<Id, sobject> oldRecordsMap);//with values method we get List<sobject>..
    
    void afterUpdate(Map<Id, sobject> newRecordsMap, Map<Id, sobject> oldRecordsMap);
    
    void beforeDelete(List<Sobject> oldRecordsList, Map<Id, sobject> oldRecordsMap);
    
    void afterDelete(Map<Id, sobject> oldRecordsMap);
    
    void afterUnDelete(List<Sobject> newRecordsList, Map<Id, sobject> newRecordsMap);
        
}