public class OpportunityCalculator {
    
    // Bad practice: No class documentation
    // Bad practice: No encapsulation
    public Decimal totalAmount;
    public Integer itemCount;
    
    // Bad practice: Method with no parameters
    public void calculateTotal() {
        // Bad practice: No exception handling
        List<Opportunity> opps = [SELECT Id, Amount FROM Opportunity];
        
        // Bad practice: Processing in loop without bulkification
        for(Opportunity opp : opps) {
            // Bad practice: No validation
            totalAmount += opp.Amount;
            itemCount++;
        }
    }
    
    // Bad practice: Method with no return type but returns value
    public Decimal getTotal() {
        // Bad practice: No calculation logic
        return 0;
    }
    
    // Bad practice: Method with no parameters and no real purpose
    public void debugCalculation() {
        // Bad practice: System.debug in production code
        System.debug('Total Amount: ' + totalAmount);
        System.debug('Item Count: ' + itemCount);
    }
    
    // Bad practice: Method with unused parameters
    public void calculateWithParams(Decimal param1, Integer param2) {
        // Bad practice: Not using parameters
        calculateTotal();
    }
    
    // Bad practice: Method that doesn't do anything useful
    public void emptyMethod() {
        // Bad practice: Empty method
    }
}
