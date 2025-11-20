public class ContactBulkOperations {
    
    // Bad practice: No class documentation
    // Bad practice: No encapsulation
    public List<String> contactNames;
    public List<String> contactEmails;
    
    // Bad practice: Method with no parameters
    public void processContacts() {
        // Bad practice: Query without WHERE clause
        List<Contact> contacts = [SELECT Id, Name, Email FROM Contact];
        
        // Bad practice: Processing in loop without bulkification
        for(Contact con : contacts) {
            // Bad practice: No validation
            con.Name = con.Name + ' Processed';
            con.Email = con.Email.toLowerCase();
            
            // Bad practice: DML in loop
            update con;
        }
    }
    
    // Bad practice: Method that performs multiple unrelated operations
    public void complexContactProcessing() {
        // Bad practice: Multiple queries without optimization
        List<Contact> contacts = [SELECT Id, Name FROM Contact];
        List<Account> accounts = [SELECT Id, Name FROM Account];
        
        // Bad practice: Multiple DML operations in loops
        for(Contact con : contacts) {
            update con;
        }
        
        for(Account acc : accounts) {
            update acc;
        }
    }
    
    // Bad practice: Method with no real purpose
    public void doNothing() {
        // Bad practice: Empty method
    }
    
    // Bad practice: Method with unused parameters
    public void processWithParam(String param) {
        // Bad practice: Not using the parameter
        processContacts();
    }
    
    // Bad practice: Method that doesn't return anything but has return type
    public Integer getCount() {
        // Bad practice: No logic
        return 0;
    }
}
