import { LightningElement, api } from 'lwc';

export default class ContactSearch extends LightningElement {
    // Bad practice: No encapsulation - public variables
    @api searchTerm;
    
    // Bad practice: No error boundaries
    // Bad practice: Method with no real functionality
    handleSearch() {
        // Bad practice: Synchronous call instead of async/await
        let xhr = new XMLHttpRequest();
        xhr.open('GET', '/searchContacts?term=' + this.searchTerm);
        xhr.send();
        
        // Bad practice: No error handling
        console.log('Search initiated');
    }
    
    // Bad practice: Method with no parameters and no real purpose
    clearSearch() {
        // Bad practice: No actual clearing logic
        console.log('Clear search clicked');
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
