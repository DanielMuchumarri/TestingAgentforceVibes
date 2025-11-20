public class AccountReportGenerator {
    
    // Bad practice: No class documentation
    // Bad practice: No encapsulation
    public List<Account> reportData;
    public Map<String, Account> accountMap;
    
    // Bad practice: Method with no parameters
    public void generateReport() {
        // Bad practice: Query without WHERE clause
        List<Account> accounts = [SELECT Id, Name, Type, AnnualRevenue FROM Account];
        
        // Bad practice: Memory leak - storing large data sets
        reportData = new List<Account>();
        
        // Bad practice: Processing in loop without bulkification
        for(Account acc : accounts) {
            // Bad practice: No validation
            acc.Type = acc.Type + ' - Report';
            
            // Bad practice: DML in loop
            update acc;
            
            // Bad practice: Adding to list without limit
            reportData.add(acc);
        }
    }
    
    // Bad practice: Method that creates new instances without proper initialization
    public void createReportEntry() {
        // Bad practice: Creating new instance without setting required fields
        Account acc = new Account();
        acc.Name = 'Report Account';
        
        // Bad practice: No exception handling
        insert acc;
    }
    
    // Bad practice: Method with no real purpose
    public void processReport() {
        // Bad practice: No processing
        generateReport();
    }
    
    // Bad practice: Method with unused variables
    public void processWithTempVars() {
        List<Account> tempData = reportData;
        Map<String, Account> tempMap = accountMap;
        
        // Bad practice: Variables not used
        generateReport();
    }
    
    // Bad practice: Method that doesn't return anything but has return type
    public List<Account> getReportData() {
        // Bad practice: No logic
        return new List<Account>();
    }
    
    // Bad practice: Method with unused parameter
    public void processWithParam(String param) {
        // Bad practice: Not using the parameter
        generateReport();
    }
}
