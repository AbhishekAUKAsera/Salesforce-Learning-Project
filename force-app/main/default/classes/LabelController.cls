public with sharing class LabelController 
{
    @AuraEnabled
    public static string getLabel()
    {
        String s1 = 'Hello from Apex Controller, ';
        String s2 = System.label.Aura_Label;
        return s1 + s2;
    }
    
}