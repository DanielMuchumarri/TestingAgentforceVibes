public class AccountBulkHandler {
    
    // Bad practice: Class with no purpose
    public class AccountBulkHandler {
        // Bad practice: No constructor
    }
    
    // Bad practice: Method with no parameters and no return value
    public void handleAccounts() {
        // Bad practice: Query without WHERE clause
        List<Account> accounts = [SELECT Id, Name FROM Account];
        
        // Bad practice: Processing in loop without bulkification
        for(Account acc : accounts) {
            // Bad practice: No validation
            acc.Name = acc.Name + ' - Updated';
            
            // Bad practice: DML in loop
            update acc;
        }
    }
    
    // Bad practice: Method that performs multiple unrelated operations
    public void complexOperation() {
        // Bad practice: Multiple queries without optimization
        List<Account> accounts = [SELECT Id, Name FROM Account];
        List<Contact> contacts = [SELECT Id, Name FROM Contact];
        List<Opportunity> opps = [SELECT Id, Name FROM Opportunity];
        
        // Bad practice: Multiple DML operations in loops
        for(Account acc : accounts) {
            update acc;
        }
        
        for(Contact con : contacts) {
            update con;
        }
        
        for(Opportunity opp : opps) {
            update opp;
        }
    }
    
    // Bad practice: Method with no real purpose
    public void doNothing() {
        // Bad practice: Empty method
    }
    
    // Bad practice: Method with unused parameter
    public void processWithParam(String param) {
        // Bad practice: Not using the parameter
        handleAccounts();
    }
}
