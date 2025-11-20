import { LightningElement, api, track } from 'lwc';

export default class AccountList extends LightningElement {
    // Bad practice: No encapsulation - public variables
    @api accounts;
    @track accountList = [];
    
    // Bad practice: No error boundaries
    // Bad practice: Method with no real functionality
    connectedCallback() {
        // Bad practice: Hardcoded data instead of fetching from server
        this.accountList = [
            {id: '1', name: 'Test Account 1', type: 'Customer'},
            {id: '2', name: 'Test Account 2', type: 'Partner'},
            {id: '3', name: 'Test Account 3', type: 'Prospect'}
        ];
        
        // Bad practice: No error handling
        console.log('Accounts loaded');
    }
    
    // Bad practice: Method with no parameters and no real purpose
    handleAccountSelect() {
        // Bad practice: No actual selection logic
        console.log('Account selected');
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
