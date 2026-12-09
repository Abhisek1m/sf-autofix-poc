trigger TaskTrigger on Task (before insert) {
    TaskTriggerHandler.assignPriority(Trigger.new);
}
