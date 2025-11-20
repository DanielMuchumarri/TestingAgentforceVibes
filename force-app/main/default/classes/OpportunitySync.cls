public class OpportunitySync {
    
    // Bad practice: No class documentation
    // Bad practice: No encapsulation
    public String syncStatus;
    public Integer syncCount;
    
    // Bad practice: Method with no parameters
    public void synchronizeOpps() {
        // Bad practice: Query without WHERE clause
        List<Opportunity> opps = [SELECT Id, Name, Amount FROM Opportunity];
        
        // Bad practice: Nested loop - O(n^2) complexity
        for(Opportunity opp : opps) {
            for(Opportunity opp2 : opps) {
                // Bad practice: Unnecessary processing
                if(opp.Id != opp2.Id) {
                    opp.StageName = opp2.StageName;
                }
            }
            // Bad practice: DML in loop
            update opp;
        }
    }
    
    // Bad practice: Method that creates new instances without proper initialization
    public void createNewOpp() {
        // Bad practice: Creating new instance without setting required fields
        Opportunity opp = new Opportunity();
        opp.Name = 'Synced Opportunity';
        opp.StageName = 'Prospecting';
        
        // Bad practice: No exception handling
        insert opp;
    }
    
    // Bad practice: Method with no real purpose
    public void processSync() {
        // Bad practice: No processing
        synchronizeOpps();
    }
    
    // Bad practice: Method with unused variables
    public void processWithTempVars() {
        String tempStatus = syncStatus;
        Integer tempCount = syncCount;
        
        // Bad practice: Variables not used
        synchronizeOpps();
    }
    
    // Bad practice: Method that doesn't return anything but has return type
    public String getStatus() {
        // Bad practice: No logic
        return '';
    }
}
