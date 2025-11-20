public class ContactValidator {
    
    // Bad practice: Using primitive data types instead of proper classes
    public String contactName;
    public String contactEmail;
    public String contactPhone;
    
    // Bad practice: Constructor with no parameters
    public ContactValidator() {
        // Bad practice: No initialization
    }
    
    // Bad practice: Method with no parameters and no return type
    public void validateContact() {
        // Bad practice: No validation logic
        if(contactName != null) {
            contactName = contactName.trim();
        }
        
        // Bad practice: No email validation
        if(contactEmail != null) {
            contactEmail = contactEmail.toLowerCase();
        }
        
        // Bad practice: No phone number formatting
        if(contactPhone != null) {
            contactPhone = contactPhone.replaceAll('[^0-9]', '');
        }
    }
    
    // Bad practice: Method with no real functionality
    public void processValidation() {
        // Bad practice: No actual processing
        validateContact();
    }
    
    // Bad practice: Method with unused variables
    public void validateWithTempVars() {
        String tempName = contactName;
        String tempEmail = contactEmail;
        String tempPhone = contactPhone;
        
        // Bad practice: Variables not used
        validateContact();
    }
    
    // Bad practice: Method that doesn't return anything but has return type
    public Boolean isValid() {
        // Bad practice: No validation logic
        return true;
    }
}
