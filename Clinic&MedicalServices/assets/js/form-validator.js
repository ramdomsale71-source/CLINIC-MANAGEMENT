/* ===========================
   Form Validation & Handling
   =========================== */

class FormValidator {
    constructor(formId) {
        this.form = document.getElementById(formId);
        this.errors = {};
        this.isValid = true;
    }
    
    /**
     * Add validation rule
     */
    required(fieldName, message = null) {
        const field = this.form.querySelector(`[name="${fieldName}"]`);
        if (!field) return this;
        
        message = message || `${fieldName} is required`;
        
        if (!field.value.trim()) {
            this.addError(fieldName, message);
        } else {
            this.removeError(fieldName);
        }
        
        return this;
    }
    
    /**
     * Email validation
     */
    email(fieldName, message = null) {
        const field = this.form.querySelector(`[name="${fieldName}"]`);
        if (!field || !field.value) return this;
        
        message = message || 'Please enter a valid email';
        const regex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        
        if (!regex.test(field.value)) {
            this.addError(fieldName, message);
        } else {
            this.removeError(fieldName);
        }
        
        return this;
    }
    
    /**
     * Phone validation
     */
    phone(fieldName, message = null) {
        const field = this.form.querySelector(`[name="${fieldName}"]`);
        if (!field || !field.value) return this;
        
        message = message || 'Please enter a valid phone number';
        const regex = /^[\d\s\-\+\(\)]{10,}$/;
        
        if (!regex.test(field.value)) {
            this.addError(fieldName, message);
        } else {
            this.removeError(fieldName);
        }
        
        return this;
    }
    
    /**
     * Min length validation
     */
    minLength(fieldName, length, message = null) {
        const field = this.form.querySelector(`[name="${fieldName}"]`);
        if (!field || !field.value) return this;
        
        message = message || `Minimum ${length} characters required`;
        
        if (field.value.length < length) {
            this.addError(fieldName, message);
        } else {
            this.removeError(fieldName);
        }
        
        return this;
    }
    
    /**
     * Max length validation
     */
    maxLength(fieldName, length, message = null) {
        const field = this.form.querySelector(`[name="${fieldName}"]`);
        if (!field || !field.value) return this;
        
        message = message || `Maximum ${length} characters allowed`;
        
        if (field.value.length > length) {
            this.addError(fieldName, message);
        } else {
            this.removeError(fieldName);
        }
        
        return this;
    }
    
    /**
     * Number validation
     */
    number(fieldName, message = null) {
        const field = this.form.querySelector(`[name="${fieldName}"]`);
        if (!field || !field.value) return this;
        
        message = message || 'Please enter a valid number';
        
        if (isNaN(field.value)) {
            this.addError(fieldName, message);
        } else {
            this.removeError(fieldName);
        }
        
        return this;
    }
    
    /**
     * Custom regex validation
     */
    regex(fieldName, pattern, message = null) {
        const field = this.form.querySelector(`[name="${fieldName}"]`);
        if (!field || !field.value) return this;
        
        message = message || 'Invalid format';
        const regex = new RegExp(pattern);
        
        if (!regex.test(field.value)) {
            this.addError(fieldName, message);
        } else {
            this.removeError(fieldName);
        }
        
        return this;
    }
    
    /**
     * Match fields validation
     */
    match(fieldName1, fieldName2, message = null) {
        const field1 = this.form.querySelector(`[name="${fieldName1}"]`);
        const field2 = this.form.querySelector(`[name="${fieldName2}"]`);
        
        if (!field1 || !field2) return this;
        
        message = message || `${fieldName1} and ${fieldName2} must match`;
        
        if (field1.value !== field2.value) {
            this.addError(fieldName1, message);
        } else {
            this.removeError(fieldName1);
        }
        
        return this;
    }
    
    /**
     * Add error
     */
    addError(fieldName, message) {
        this.errors[fieldName] = message;
        this.isValid = false;
        this.showFieldError(fieldName, message);
    }
    
    /**
     * Remove error
     */
    removeError(fieldName) {
        delete this.errors[fieldName];
        this.hideFieldError(fieldName);
    }
    
    /**
     * Show field error
     */
    showFieldError(fieldName, message) {
        const field = this.form.querySelector(`[name="${fieldName}"]`);
        if (!field) return;
        
        field.classList.add('is-invalid');
        field.style.borderColor = '#e74c3c';
        
        let errorDiv = field.nextElementSibling;
        if (!errorDiv || !errorDiv.classList.contains('field-error-message')) {
            errorDiv = document.createElement('div');
            errorDiv.className = 'field-error-message';
            field.parentNode.insertBefore(errorDiv, field.nextSibling);
        }
        
        errorDiv.textContent = message;
        errorDiv.style.cssText = 'color: #e74c3c; font-size: 12px; margin-top: 5px;';
    }
    
    /**
     * Hide field error
     */
    hideFieldError(fieldName) {
        const field = this.form.querySelector(`[name="${fieldName}"]`);
        if (!field) return;
        
        field.classList.remove('is-invalid');
        field.style.borderColor = '';
        
        const errorDiv = field.nextElementSibling;
        if (errorDiv && errorDiv.classList.contains('field-error-message')) {
            errorDiv.textContent = '';
        }
    }
    
    /**
     * Check if valid
     */
    isFormValid() {
        return Object.keys(this.errors).length === 0;
    }
    
    /**
     * Get all errors
     */
    getErrors() {
        return this.errors;
    }
    
    /**
     * Clear all errors
     */
    clearErrors() {
        this.errors = {};
        this.isValid = true;
        
        this.form.querySelectorAll('input, textarea, select').forEach(field => {
            field.classList.remove('is-invalid');
            field.style.borderColor = '';
        });
        
        this.form.querySelectorAll('.field-error-message').forEach(div => {
            div.textContent = '';
        });
    }
}

// Export
window.FormValidator = FormValidator;
