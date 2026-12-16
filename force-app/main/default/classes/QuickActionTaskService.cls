public with sharing class QuickActionTaskService {
    @AuraEnabled
    public static Id createTask(String subject, String description) {
        if (String.isBlank(subject)) {
            throw new AuraHandledException('subject is Required');
        }
        Task t = new Task(Subject = subject, Description = description);
        insert t;

        return t.Id;
    }
}