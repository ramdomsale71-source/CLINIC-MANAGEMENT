/* ===========================
   CLINIC & MEDICAL SERVICES
   Main JavaScript
   =========================== */

// ===========================
// Utility Functions
// ===========================

/**
 * Show an alert/message to the user
 */
function showAlert(message, type = 'success') {
    const alertDiv = document.createElement('div');
    alertDiv.className = `message-alert ${type}`;
    
    let icon = 'fa-check-circle';
    if (type === 'error') icon = 'fa-exclamation-circle';
    if (type === 'warning') icon = 'fa-exclamation-triangle';
    if (type === 'info') icon = 'fa-info-circle';
    
    alertDiv.innerHTML = `
        <i class="fas ${icon}"></i>
        <div>${message}</div>
    `;
    
    const container = document.querySelector('.container') || document.querySelector('.container-full') || document.body;
    container.insertBefore(alertDiv, container.firstChild);
    
    // Auto remove after 5 seconds
    setTimeout(() => {
        alertDiv.style.opacity = '0';
        setTimeout(() => alertDiv.remove(), 300);
    }, 5000);
}

/**
 * Confirm action with dialog
 */
function confirmAction(message) {
    return confirm(message || 'Are you sure you want to proceed?');
}

/**
 * Format date to readable format
 */
function formatDate(dateString) {
    const date = new Date(dateString);
    return date.toLocaleDateString('en-US', {
        year: 'numeric',
        month: 'long',
        day: 'numeric'
    });
}

/**
 * Format datetime
 */
function formatDateTime(dateString) {
    const date = new Date(dateString);
    return date.toLocaleDateString('en-US', {
        year: 'numeric',
        month: 'short',
        day: 'numeric',
        hour: '2-digit',
        minute: '2-digit'
    });
}

/**
 * Sanitize string (basic XSS prevention)
 */
function sanitizeString(str) {
    const div = document.createElement('div');
    div.textContent = str;
    return div.innerHTML;
}

/**
 * Parse JSON safely
 */
function parseJSON(str) {
    try {
        return JSON.parse(str);
    } catch (e) {
        console.error('JSON Parse Error:', e);
        return null;
    }
}

// ===========================
// Modal Functions
// ===========================

/**
 * Open modal
 */
function openModal(modalId) {
    const modal = document.getElementById(modalId);
    if (modal) {
        modal.classList.add('show');
        document.body.style.overflow = 'hidden';
    }
}

/**
 * Close modal
 */
function closeModal(modalId) {
    const modal = document.getElementById(modalId);
    if (modal) {
        modal.classList.remove('show');
        document.body.style.overflow = 'auto';
    }
}

/**
 * Toggle modal
 */
function toggleModal(modalId) {
    const modal = document.getElementById(modalId);
    if (modal) {
        modal.classList.toggle('show');
        if (modal.classList.contains('show')) {
            document.body.style.overflow = 'hidden';
        } else {
            document.body.style.overflow = 'auto';
        }
    }
}

// ===========================
// Form Functions
// ===========================

/**
 * Validate email
 */
function isValidEmail(email) {
    const regex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return regex.test(email);
}

/**
 * Validate phone
 */
function isValidPhone(phone) {
    const regex = /^[\d\s\-\+\(\)]+$/;
    return regex.test(phone) && phone.length >= 10;
}

/**
 * Clear form
 */
function clearForm(formId) {
    const form = document.getElementById(formId);
    if (form) {
        form.reset();
    }
}

/**
 * Get form data as object
 */
function getFormData(formId) {
    const form = document.getElementById(formId);
    if (!form) return null;
    
    const formData = new FormData(form);
    const data = {};
    
    for (let [key, value] of formData.entries()) {
        data[key] = value;
    }
    
    return data;
}

/**
 * Validate form
 */
function validateForm(formId, rules) {
    const form = document.getElementById(formId);
    if (!form) return false;
    
    const data = getFormData(formId);
    let isValid = true;
    
    for (let field in rules) {
        const fieldElement = form.querySelector(`[name="${field}"]`);
        if (!fieldElement) continue;
        
        const value = data[field];
        const rule = rules[field];
        
        if (rule.required && !value) {
            showFieldError(fieldElement, rule.message || `${field} is required`);
            isValid = false;
        } else if (rule.email && !isValidEmail(value)) {
            showFieldError(fieldElement, 'Please enter a valid email');
            isValid = false;
        } else if (rule.phone && !isValidPhone(value)) {
            showFieldError(fieldElement, 'Please enter a valid phone number');
            isValid = false;
        } else if (rule.minLength && value.length < rule.minLength) {
            showFieldError(fieldElement, `Minimum ${rule.minLength} characters required`);
            isValid = false;
        } else if (rule.maxLength && value.length > rule.maxLength) {
            showFieldError(fieldElement, `Maximum ${rule.maxLength} characters allowed`);
            isValid = false;
        } else {
            clearFieldError(fieldElement);
        }
    }
    
    return isValid;
}

/**
 * Show form field error
 */
function showFieldError(fieldElement, message) {
    fieldElement.classList.add('is-invalid');
    let errorDiv = fieldElement.nextElementSibling;
    
    if (!errorDiv || !errorDiv.classList.contains('field-error')) {
        errorDiv = document.createElement('div');
        errorDiv.className = 'field-error';
        fieldElement.parentNode.insertBefore(errorDiv, fieldElement.nextSibling);
    }
    
    errorDiv.textContent = message;
    errorDiv.style.color = '#e74c3c';
    errorDiv.style.fontSize = '12px';
    errorDiv.style.marginTop = '5px';
}

/**
 * Clear form field error
 */
function clearFieldError(fieldElement) {
    fieldElement.classList.remove('is-invalid');
    const errorDiv = fieldElement.nextElementSibling;
    if (errorDiv && errorDiv.classList.contains('field-error')) {
        errorDiv.textContent = '';
    }
}

// ===========================
// Table Functions
// ===========================

/**
 * Delete table row with confirmation
 */
function deleteTableRow(button, message = 'Are you sure you want to delete this record?') {
    if (!confirmAction(message)) return;
    
    const row = button.closest('tr');
    if (row) {
        row.remove();
    }
}

/**
 * Export table to CSV
 */
function exportTableToCSV(tableId, filename = 'export.csv') {
    const table = document.getElementById(tableId);
    if (!table) return;
    
    let csv = [];
    const rows = table.querySelectorAll('tr');
    
    rows.forEach(row => {
        let csvRow = [];
        const cells = row.querySelectorAll('th, td');
        cells.forEach(cell => {
            csvRow.push('"' + cell.textContent.replace(/"/g, '""') + '"');
        });
        csv.push(csvRow.join(','));
    });
    
    downloadCSV(csv.join('\n'), filename);
}

/**
 * Download CSV file
 */
function downloadCSV(csv, filename) {
    const blob = new Blob([csv], { type: 'text/csv' });
    const url = window.URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = filename;
    document.body.appendChild(a);
    a.click();
    document.body.removeChild(a);
    window.URL.revokeObjectURL(url);
}

/**
 * Print table
 */
function printTable(tableId) {
    const table = document.getElementById(tableId);
    if (!table) return;
    
    const printWindow = window.open('', '', 'height=400,width=800');
    printWindow.document.write(table.outerHTML);
    printWindow.document.close();
    printWindow.print();
}

// ===========================
// API Functions
// ===========================

/**
 * Make API request
 */
async function apiRequest(url, options = {}) {
    const defaultOptions = {
        method: 'GET',
        headers: {
            'Content-Type': 'application/json'
        }
    };
    
    const finalOptions = { ...defaultOptions, ...options };
    
    try {
        const response = await fetch(url, finalOptions);
        const data = await response.json();
        
        if (!response.ok) {
            throw new Error(data.message || `HTTP error! status: ${response.status}`);
        }
        
        return data;
    } catch (error) {
        console.error('API Error:', error);
        throw error;
    }
}

/**
 * Submit form via AJAX
 */
async function submitFormAjax(formId, actionUrl) {
    const form = document.getElementById(formId);
    if (!form) return false;
    
    const formData = new FormData(form);
    
    try {
        const response = await fetch(actionUrl, {
            method: 'POST',
            body: formData
        });
        
        const data = await response.json();
        
        if (response.ok) {
            showAlert(data.message || 'Action successful!', 'success');
            clearForm(formId);
            return data;
        } else {
            showAlert(data.message || 'An error occurred', 'error');
            return null;
        }
    } catch (error) {
        console.error('Form submission error:', error);
        showAlert('An error occurred while processing your request', 'error');
        return null;
    }
}

// ===========================
// Navigation Functions
// ===========================

/**
 * Mark active nav item
 */
function markActiveNav() {
    const currentPage = window.location.pathname.split('/').pop() || 'index.php';
    const navLinks = document.querySelectorAll('.sidebar a, .navbar a');
    
    navLinks.forEach(link => {
        const href = link.getAttribute('href');
        if (href && href.includes(currentPage)) {
            link.classList.add('active');
        } else {
            link.classList.remove('active');
        }
    });
}

// ===========================
// Storage Functions
// ===========================

/**
 * Set local storage
 */
function setLocalStorage(key, value) {
    try {
        localStorage.setItem(key, JSON.stringify(value));
    } catch (e) {
        console.error('LocalStorage Error:', e);
    }
}

/**
 * Get local storage
 */
function getLocalStorage(key) {
    try {
        const value = localStorage.getItem(key);
        return value ? JSON.parse(value) : null;
    } catch (e) {
        console.error('LocalStorage Error:', e);
        return null;
    }
}

/**
 * Remove local storage
 */
function removeLocalStorage(key) {
    try {
        localStorage.removeItem(key);
    } catch (e) {
        console.error('LocalStorage Error:', e);
    }
}

// ===========================
// Document Ready
// ===========================

document.addEventListener('DOMContentLoaded', function() {
    // Mark active navigation
    markActiveNav();
    
    // Close modals on click outside
    document.querySelectorAll('.modal').forEach(modal => {
        modal.addEventListener('click', function(e) {
            if (e.target === this) {
                closeModal(this.id);
            }
        });
    });
    
    // Modal close buttons
    document.querySelectorAll('.modal-close').forEach(btn => {
        btn.addEventListener('click', function() {
            const modal = this.closest('.modal');
            if (modal) {
                closeModal(modal.id);
            }
        });
    });
    
    // Clear errors on input
    document.querySelectorAll('input, textarea, select').forEach(field => {
        field.addEventListener('focus', function() {
            clearFieldError(this);
        });
    });
});

// ===========================
// Loading Spinner
// ===========================

/**
 * Show loading spinner
 */
function showLoading(message = 'Loading...') {
    removeLoading();
    
    const spinner = document.createElement('div');
    spinner.id = 'loading-spinner';
    spinner.style.cssText = `
        position: fixed;
        top: 50%;
        left: 50%;
        transform: translate(-50%, -50%);
        z-index: 9999;
        text-align: center;
    `;
    
    spinner.innerHTML = `
        <div style="font-size: 48px; margin-bottom: 20px;">
            <i class="fas fa-spinner fa-spin" style="color: #2E6F40;"></i>
        </div>
        <div style="color: #333; font-size: 16px;">${message}</div>
    `;
    
    document.body.appendChild(spinner);
}

/**
 * Remove loading spinner
 */
function removeLoading() {
    const spinner = document.getElementById('loading-spinner');
    if (spinner) {
        spinner.remove();
    }
}

// ===========================
// Debounce Helper
// ===========================

/**
 * Debounce function
 */
function debounce(func, wait) {
    let timeout;
    return function executedFunction(...args) {
        const later = () => {
            clearTimeout(timeout);
            func(...args);
        };
        clearTimeout(timeout);
        timeout = setTimeout(later, wait);
    };
}

// ===========================
// Export for external use
// ===========================

window.ClinicApp = {
    showAlert,
    confirmAction,
    formatDate,
    formatDateTime,
    sanitizeString,
    parseJSON,
    openModal,
    closeModal,
    toggleModal,
    isValidEmail,
    isValidPhone,
    clearForm,
    getFormData,
    validateForm,
    deleteTableRow,
    exportTableToCSV,
    printTable,
    apiRequest,
    submitFormAjax,
    markActiveNav,
    setLocalStorage,
    getLocalStorage,
    removeLocalStorage,
    showLoading,
    removeLoading,
    debounce
};
