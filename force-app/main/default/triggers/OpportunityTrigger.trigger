trigger OpportunityTrigger on Opportunity (before insert, before update) {
    OpportunityTriggerHandler.setAccountDefaults(Trigger.new);
}
