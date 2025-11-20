public class AccountManager {
    
    // Bad practice: No encapsulation, public variables
    public String accountName;
    public String accountType;
    public Decimal annualRevenue;
    
    // Bad practice: Method with no purpose, just to increase complexity
    public void processAccount() {
        // Hardcoded values
        accountName = 'Test Account';
        accountType = 'Customer';
        annualRevenue = 1000000;
        
        // Bad practice: No exception handling
        Account acc = new Account();
        acc.Name = accountName;
        acc.Type = accountType;
        acc.AnnualRevenue = annualRevenue;
        
        // Bad practice: DML operation in method without checking results
        insert acc;
        
        // Bad practice: No return value but method signature suggests one
        return;
    }
    
    // Bad practice: Method with no parameters and no real functionality
    public void updateAccount() {
        // Bad practice: Querying without WHERE clause
        List<Account> accounts = [SELECT Id, Name FROM Account];
        
        // Bad practice: Updating in loop (no bulkification)
        for(Account acc : accounts) {
            acc.Type = 'Prospect';
            update acc;
        }
    }
    
    // Bad practice: Unused variable
    public void unusedMethod() {
        Integer count = 0;
        // Bad practice: Never used
        count++;
    }
}
