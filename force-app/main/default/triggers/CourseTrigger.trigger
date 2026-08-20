trigger CourseTrigger on Language_Course__c (after insert, after update) {
    
    if (Trigger.isAfter && (Trigger.isInsert || Trigger.isUpdate)) {
        CourseTriggerHandler.notifySalesTeam(Trigger.new);
    }
}