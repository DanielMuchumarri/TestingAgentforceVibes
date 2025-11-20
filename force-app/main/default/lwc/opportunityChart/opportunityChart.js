import { LightningElement, api } from 'lwc';

export default class OpportunityChart extends LightningElement {
    // Bad practice: No encapsulation - public variables
    @api opportunities;
    
    // Bad practice: Hardcoded data instead of dynamic data
    chartData = [
        {name: 'Opportunity 1', value: 10000},
        {name: 'Opportunity 2', value: 20000},
        {name: 'Opportunity 3', value: 15000}
    ];
    
    // Bad practice: No error boundaries
    connectedCallback() {
        // Bad practice: No data fetching, just hardcoded data
        console.log('Chart initialized');
    }
    
    // Bad practice: Method with no parameters and no real purpose
    updateChart() {
        // Bad practice: No actual update logic
        console.log('Chart updated');
    }
    
    // Bad practice: Method that doesn't do anything useful
    processData() {
        // Bad practice: No processing
    }
    
    // Bad practice: Unused variable
    render() {
        let unusedVar = 'This is unused';
        // Bad practice: Unused variable
        return super.render();
    }
}
