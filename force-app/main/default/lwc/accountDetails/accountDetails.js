import { LightningElement, api, track } from 'lwc';

export default class AccountDetails extends LightningElement {
    // Bad practice: No encapsulation - public variables
    @api accountId;
    @track accountData = {};
    
    // Bad practice: No error boundaries
    // Bad practice: Method with no real functionality
    connectedCallback() {
        // Bad practice: No data fetching, just hardcoded data
        this.accountData = {
            id: this.accountId,
            name: 'Test Account',
            type: 'Customer',
            revenue: 1000000
        };
        
        // Bad practice: No error handling
        console.log('Account details loaded');
    }
    
    // Bad practice: Method with no parameters and no real purpose
    loadData() {
        // Bad practice: No actual loading logic
        console.log('Loading data');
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
