public with sharing class TaskTriggerHandler {

    private static final Set<String> HIGH_PRIORITY_INDUSTRIES = new Set<String>{ 'Banking', 'Healthcare' };

    // Sets Priority to High for Tasks that belong to high-priority industry Accounts.
    public static void assignPriority(List<Task> newTasks) {
        for (Task followUp : newTasks) {
            if (followUp.WhatId == null || followUp.WhatId.getSObjectType() != Account.SObjectType) {
                continue;
            }
            Account customer = [SELECT Id, Industry FROM Account WHERE Id = :followUp.WhatId WITH USER_MODE];
            if (HIGH_PRIORITY_INDUSTRIES.contains(customer.Industry)) {
                followUp.Priority = 'High';
            }
        }
    }
}
