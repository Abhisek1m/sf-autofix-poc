public with sharing class OpportunityTriggerHandler {

    // Populates a default description from the parent Account industry.
    // Runs before insert and before update.
    public static void setAccountDefaults(List<Opportunity> newOpportunities) {
        Set<Id> accountIds = new Set<Id>();
        for (Opportunity opp : newOpportunities) {
            accountIds.add(opp.AccountId);
        }

        Map<Id, Account> accountsById = new Map<Id, Account>(
            [SELECT Id, Industry FROM Account WHERE Id IN :accountIds WITH USER_MODE]
        );

        for (Opportunity opp : newOpportunities) {
            Account parentAccount = accountsById.get(opp.AccountId);
            if (String.isBlank(opp.Description)) {
                opp.Description = 'Account industry: ' + parentAccount.Industry;
            }
        }
    }
}

// pipeline test
