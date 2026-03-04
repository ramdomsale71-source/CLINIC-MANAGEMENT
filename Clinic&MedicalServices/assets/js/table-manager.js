/* ===========================
   Table Utilities
   =========================== */

class TableManager {
    constructor(tableId) {
        this.table = document.getElementById(tableId);
        this.tbody = this.table ? this.table.querySelector('tbody') : null;
    }
    
    /**
     * Add row to table
     */
    addRow(data) {
        if (!this.tbody) return;
        
        const row = document.createElement('tr');
        const keys = Object.keys(data);
        
        keys.forEach(key => {
            const td = document.createElement('td');
            td.textContent = data[key];
            row.appendChild(td);
        });
        
        this.tbody.appendChild(row);
        return row;
    }
    
    /**
     * Remove row from table
     */
    removeRow(rowIndex) {
        if (!this.tbody) return;
        
        const rows = this.tbody.querySelectorAll('tr');
        if (rows[rowIndex]) {
            rows[rowIndex].remove();
        }
    }
    
    /**
     * Remove row by data
     */
    removeRowByData(key, value) {
        if (!this.tbody) return;
        
        const rows = this.tbody.querySelectorAll('tr');
        rows.forEach(row => {
            const cells = row.querySelectorAll('td');
            if (cells[key] && cells[key].textContent === value) {
                row.remove();
            }
        });
    }
    
    /**
     * Update row
     */
    updateRow(rowIndex, data) {
        if (!this.tbody) return;
        
        const rows = this.tbody.querySelectorAll('tr');
        const row = rows[rowIndex];
        if (!row) return;
        
        const cells = row.querySelectorAll('td');
        const keys = Object.keys(data);
        
        keys.forEach((key, index) => {
            if (cells[index]) {
                cells[index].textContent = data[key];
            }
        });
    }
    
    /**
     * Clear table
     */
    clear() {
        if (!this.tbody) return;
        this.tbody.innerHTML = '';
    }
    
    /**
     * Get table data
     */
    getData() {
        if (!this.table) return [];
        
        const data = [];
        const rows = this.tbody.querySelectorAll('tr');
        
        rows.forEach(row => {
            const rowData = {};
            const cells = row.querySelectorAll('td');
            cells.forEach((cell, index) => {
                rowData[`col_${index}`] = cell.textContent;
            });
            data.push(rowData);
        });
        
        return data;
    }
    
    /**
     * Search in table
     */
    search(keyword) {
        if (!this.table) return;
        
        const rows = this.tbody.querySelectorAll('tr');
        const lowerKeyword = keyword.toLowerCase();
        
        rows.forEach(row => {
            const text = row.textContent.toLowerCase();
            row.style.display = text.includes(lowerKeyword) ? '' : 'none';
        });
    }
    
    /**
     * Sort table
     */
    sort(columnIndex, ascending = true) {
        if (!this.tbody) return;
        
        const rows = Array.from(this.tbody.querySelectorAll('tr'));
        
        rows.sort((a, b) => {
            const cellA = a.cells[columnIndex].textContent.trim();
            const cellB = b.cells[columnIndex].textContent.trim();
            
            if (isNaN(cellA) || isNaN(cellB)) {
                return ascending ? 
                    cellA.localeCompare(cellB) : 
                    cellB.localeCompare(cellA);
            } else {
                return ascending ? 
                    cellA - cellB : 
                    cellB - cellA;
            }
        });
        
        rows.forEach(row => this.tbody.appendChild(row));
    }
    
    /**
     * Export to JSON
     */
    exportJSON(filename = 'export.json') {
        const data = this.getData();
        const json = JSON.stringify(data, null, 2);
        this.downloadFile(json, filename, 'application/json');
    }
    
    /**
     * Export to CSV
     */
    exportCSV(filename = 'export.csv') {
        if (!this.table) return;
        
        let csv = [];
        const rows = this.table.querySelectorAll('tr');
        
        rows.forEach(row => {
            let csvRow = [];
            const cells = row.querySelectorAll('th, td');
            cells.forEach(cell => {
                csvRow.push('"' + cell.textContent.replace(/"/g, '""') + '"');
            });
            csv.push(csvRow.join(','));
        });
        
        this.downloadFile(csv.join('\n'), filename, 'text/csv');
    }
    
    /**
     * Download file
     */
    downloadFile(content, filename, type) {
        const blob = new Blob([content], { type });
        const url = window.URL.createObjectURL(blob);
        const link = document.createElement('a');
        link.href = url;
        link.download = filename;
        document.body.appendChild(link);
        link.click();
        document.body.removeChild(link);
        window.URL.revokeObjectURL(url);
    }
    
    /**
     * Print table
     */
    print() {
        if (!this.table) return;
        
        const printWindow = window.open('', '', 'height=400,width=800');
        printWindow.document.write(this.table.outerHTML);
        printWindow.document.close();
        printWindow.print();
    }
}

// Export
window.TableManager = TableManager;

/* ===========================
   Simple Search & Filter
   =========================== */

/**
 * Search in table by input
 */
function setupTableSearch(inputId, tableId) {
    const input = document.getElementById(inputId);
    const table = document.getElementById(tableId);
    
    if (!input || !table) return;
    
    const manager = new TableManager(tableId);
    
    input.addEventListener('keyup', function() {
        manager.search(this.value);
    });
}

/**
 * Setup column sorting
 */
function setupTableSort(tableId) {
    const table = document.getElementById(tableId);
    if (!table) return;
    
    const manager = new TableManager(tableId);
    const headers = table.querySelectorAll('th');
    
    headers.forEach((header, index) => {
        const button = document.createElement('button');
        button.textContent = '↕';
        button.style.cssText = 'background: none; border: none; cursor: pointer; color: inherit; margin-left: 5px; font-size: 12px;';
        button.onclick = (e) => {
            e.preventDefault();
            manager.sort(index, !header.classList.contains('sorted-asc'));
            
            headers.forEach(h => h.classList.remove('sorted-asc', 'sorted-desc'));
            if (!header.classList.contains('sorted-asc')) {
                header.classList.add('sorted-asc');
                button.textContent = '↑';
            } else {
                header.classList.add('sorted-desc');
                button.textContent = '↓';
            }
        };
        header.appendChild(button);
    });
}

/* ===========================
   Pagination
   =========================== */

class Paginator {
    constructor(tableId, rowsPerPage = 10) {
        this.table = document.getElementById(tableId);
        this.tbody = this.table ? this.table.querySelector('tbody') : null;
        this.rowsPerPage = rowsPerPage;
        this.currentPage = 1;
        this.allRows = [];
    }
    
    /**
     * Initialize pagination
     */
    init() {
        if (!this.tbody) return;
        this.allRows = Array.from(this.tbody.querySelectorAll('tr'));
        this.render();
    }
    
    /**
     * Render current page
     */
    render() {
        if (!this.tbody) return;
        
        const start = (this.currentPage - 1) * this.rowsPerPage;
        const end = start + this.rowsPerPage;
        
        this.allRows.forEach((row, index) => {
            row.style.display = (index >= start && index < end) ? '' : 'none';
        });
    }
    
    /**
     * Go to page
     */
    goToPage(page) {
        const maxPage = Math.ceil(this.allRows.length / this.rowsPerPage);
        if (page >= 1 && page <= maxPage) {
            this.currentPage = page;
            this.render();
        }
    }
    
    /**
     * Next page
     */
    nextPage() {
        const maxPage = Math.ceil(this.allRows.length / this.rowsPerPage);
        if (this.currentPage < maxPage) {
            this.currentPage++;
            this.render();
        }
    }
    
    /**
     * Previous page
     */
    prevPage() {
        if (this.currentPage > 1) {
            this.currentPage--;
            this.render();
        }
    }
    
    /**
     * Get page info
     */
    getPageInfo() {
        const maxPage = Math.ceil(this.allRows.length / this.rowsPerPage);
        return {
            currentPage: this.currentPage,
            totalPages: maxPage,
            totalRows: this.allRows.length,
            rowsPerPage: this.rowsPerPage
        };
    }
}

// Export
window.Paginator = Paginator;
