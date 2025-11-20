public class OpportunityUpdater {
    
    // Bad practice: No class-level documentation
    public void updateOpps() {
        // Bad practice: No exception handling
        List<Opportunity> opps = [SELECT Id, Name, Amount, StageName FROM Opportunity];
        
        // Bad practice: Processing in loop without bulkification
        for(Opportunity opp : opps) {
            // Bad practice: Setting values without validation
            opp.StageName = 'Closed Won';
            opp.Amount = opp.Amount * 1.1;
            
            // Bad practice: DML operation in loop
            update opp;
        }
    }
    
    // Bad practice: Method with no parameters but modifies global state
    public void updateAllOpps() {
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
            update opp;
        }
    }
    
    // Bad practice: Method that creates new instances without proper initialization
    public void createNewOpp() {
        // Bad practice: Creating new instance without setting required fields
        Opportunity opp = new Opportunity();
        opp.Name = 'New Opportunity';
        opp.StageName = 'Prospecting';
        
        // Bad practice: No exception handling
        insert opp;
    }
    
    // Bad practice: Method with no return type but returns value
    public String getOppName() {
        // Bad practice: No logic
        return 'Test Opp';
    }
    
    // Bad practice: Unused method
    public void unusedMethod() {
        // Bad practice: Empty method
    }
}
