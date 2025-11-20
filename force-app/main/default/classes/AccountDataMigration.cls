public class AccountDataMigration {
    
    // Bad practice: No class documentation
    // Bad practice: No encapsulation
    public String sourceField;
    public String targetField;
    
    // Bad practice: Method with no parameters
    public void migrateData() {
        // Bad practice: Query without WHERE clause
        List<Account> accounts = [SELECT Id, Name, Type FROM Account];
        
        // Bad practice: Processing in loop without bulkification
        for(Account acc : accounts) {
            // Bad practice: No validation
            acc.Type = sourceField;
            
            // Bad practice: DML in loop
            update acc;
        }
    }
    
    // Bad practice: Method that creates new instances without proper initialization
    public void createNewAccount() {
        // Bad practice: Creating new instance without setting required fields
        Account acc = new Account();
        acc.Name = 'Migrated Account';
        
        // Bad practice: No exception handling
        insert acc;
    }
    
    // Bad practice: Method with no parameters and no real purpose
    public void processMigration() {
        // Bad practice: No processing
        migrateData();
    }
    
    // Bad practice: Method with unused variables
    public void processWithTempVars() {
        String tempSource = sourceField;
        String tempTarget = targetField;
        
        // Bad practice: Variables not used
        migrateData();
    }
    
    // Bad practice: Method that doesn't return anything but has return type
    public Boolean isMigrated() {
        // Bad practice: No logic
        return false;
    }
}
