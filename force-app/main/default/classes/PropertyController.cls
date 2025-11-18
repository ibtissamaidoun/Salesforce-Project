public with sharing class PropertyController {
    @AuraEnabled(cacheable=true)
    public static List<Property__c> getProperties() {
        return [
            SELECT Id, Name, City__c, Price__c, Image_URL__c, Status__c
            FROM Property__c
            ORDER BY CreatedDate DESC
        ];
    }
}
