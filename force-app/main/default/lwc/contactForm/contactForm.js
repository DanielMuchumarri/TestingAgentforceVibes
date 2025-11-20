import { LightningElement, api } from 'lwc';

export default class ContactForm extends LightningElement {
    // Bad practice: No encapsulation - public variables
    @api contactName;
    @api contactEmail;
    @api contactPhone;
    
    // Bad practice: No validation
    handleSave() {
        // Bad practice: Synchronous call instead of async/await
        let xhr = new XMLHttpRequest();
        xhr.open('POST', '/saveContact');
        xhr.send({
            name: this.contactName,
            email: this.contactEmail,
            phone: this.contactPhone
        });
        
        // Bad practice: No error handling
        console.log('Contact saved');
    }
    
    // Bad practice: Method with no parameters and no real purpose
    handleCancel() {
        // Bad practice: No actual cancellation logic
        console.log('Cancel clicked');
    }
    
    // Bad practice: Method that doesn't do anything useful
    processData() {
        // Bad practice: No processing
    }
    
    // Bad practice: Global variable usage
    connectedCallback() {
        // Bad practice: Using global variables
        window.globalContactData = {
            name: this.contactName,
            email: this.contactEmail
        };
    }
}
