public class ContactProcessor {
    
    // Bad practice: Static variables that persist across calls
    public static Integer processCount = 0;
    public static String lastProcessed = '';
    
    // Bad practice: Method with hardcoded values
    public void processContacts() {
        // Bad practice: No parameter validation
        List<Contact> contacts = new List<Contact>();
        
        // Bad practice: Hardcoded query
        contacts = [SELECT Id, Name, Email FROM Contact WHERE Email != null LIMIT 100];
        
        // Bad practice: Processing in loop without bulkification
        for(Contact con : contacts) {
            // Bad practice: No exception handling
            con.Name = con.Name + ' Processed';
            con.Email = con.Email.toLowerCase();
            
            // Bad practice: DML in loop
            update con;
            
            // Bad practice: Modifying static variables without proper logic
            processCount++;
            lastProcessed = con.Name;
        }
    }
    
    // Bad practice: Method that doesn't return anything but has return type
    public Boolean validateContact() {
        // Bad practice: No logic
        return true;
    }
    
    // Bad practice: Method with no parameters and no real purpose
    public void debugInfo() {
        // Bad practice: System.debug in production code
        System.debug('Processing count: ' + processCount);
        System.debug('Last processed: ' + lastProcessed);
    }
    
    // Bad practice: Method with unused parameter
    public void processWithParam(String unusedParam) {
        // Bad practice: Not using the parameter
        processContacts();
    }
}
