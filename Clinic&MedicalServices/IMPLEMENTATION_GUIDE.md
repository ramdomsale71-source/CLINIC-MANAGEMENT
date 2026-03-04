# Implementation Guide - Modern Design System

## Quick Start

### For Developers: How to Implement the New Design System

This guide explains how to update existing pages to use the modern design system.

---

## Step 1: Update CSS Includes

In every PHP/HTML file, replace the old CSS includes with:

```html
<!-- OLD CSS (Remove these) -->
<link rel="stylesheet" href="assets/css/style.css?v=2">
<link rel="stylesheet" href="assets/css/template.css">
<link rel="stylesheet" href="assets/css/theme.css">

<!-- NEW CSS (Add these instead) -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="assets/css/modern-template.css">
<link rel="stylesheet" href="assets/css/style-modern.css">

<!-- Ensure Font Awesome is included -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
```

---

## Step 2: Update HTML Classes

Replace old class names with new ones:

### Buttons

```html
<!-- OLD -->
<button class="btn btn-default">Save</button>
<button class="btn btn-info">Info</button>

<!-- NEW -->
<button class="btn btn-primary"><i class="fa-solid fa-save"></i> Save</button>
<button class="btn btn-info"><i class="fa-solid fa-info-circle"></i> Info</button>
```

### Forms

```html
<!-- OLD -->
<input type="text" class="form-control">
<input type="email" class="form-control">

<!-- NEW -->
<input type="text" class="form-input" placeholder="Enter text...">
<input type="email" class="form-input" placeholder="your@email.com">
```

### Cards

```html
<!-- OLD -->
<div class="card">
<div class="card-header">Header</div>
<div class="card-body">Content</div>
</div>

<!-- NEW -->
<div class="card">
    <div class="card-header">Header</div>
    <p>Content</p>
</div>
```

### Alerts

```html
<!-- OLD -->
<div class="alert alert-success">Success message</div>

<!-- NEW -->
<div class="alert alert-success">
    <i class="fa-solid fa-check-circle"></i>
    <span>Success message</span>
</div>
```

### Tables

```html
<!-- OLD -->
<table class="table table-striped">

<!-- NEW -->
<table class="table">
```

---

## Step 3: Update Color References

If you have any inline styles with old colors:

```html
<!-- OLD -->
<div style="color: #2E6F40; background: #f5f0e8;">

<!-- NEW -->
<div style="color: var(--primary); background: var(--primary-bg);">
```

---

## Step 4: Use CSS Variables

Always prefer CSS variables over hardcoded values:

```css
/* OLD WAY */
.my-element {
    color: #333;
    background: #2E6F40;
    border: 1px solid #ddd;
}

/* NEW WAY */
.my-element {
    color: var(--text-color);
    background: var(--primary);
    border: 1px solid var(--border-color);
}
```

---

## Step 5: Apply Consistent Spacing

Use the spacing system:

```html
<!-- OLD -->
<div style="margin: 20px; padding: 15px;">

<!-- NEW -->
<div class="mt-5 p-4">

<!-- Or in CSS -->
<style>
.my-section {
    margin: var(--space-5);    /* 20px */
    padding: var(--space-4);   /* 16px */
}
</style>
```

---

## Step 6: Update Navigation/Header

Replace the navbar in your dashboard/modules:

```html
<!-- OLD Navbar -->
<nav class="navbar">
    <div>Module Name</div>
    <div class="navbar-right">
        <span>User</span>
        <a href="#">Logout</a>
    </div>
</nav>

<!-- NEW Navbar -->
<header class="navbar">
    <div class="logo">
        <div class="logo-icon">
            <i class="fa-solid fa-hospital"></i>
        </div>
        <span>Clinic & Medical Services</span>
    </div>
    <nav class="navbar-right">
        <span class="user-info">
            <i class="fa-solid fa-user-circle"></i> Welcome, User
        </span>
        <a href="#" class="logout-btn">
            <i class="fa-solid fa-sign-out-alt"></i> Logout
        </a>
    </nav>
</header>
```

---

## Example: Converting a Page

### Before (Old Design)

```html
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" href="assets/css/style.css">
    <link rel="stylesheet" href="assets/css/theme.css">
</head>
<body>
    <nav class="navbar">
        <h2>Incidents</h2>
    </nav>
    
    <div class="container">
        <div class="alert alert-success">Data saved!</div>
        
        <button class="btn btn-primary">Add New</button>
        
        <table class="table table-striped">
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Date</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>Test</td>
                    <td>2026-03-05</td>
                </tr>
            </tbody>
        </table>
    </div>
</body>
</html>
```

### After (New Design)

```html
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Incidents - Clinic Management</title>
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    
    <!-- Modern CSS -->
    <link rel="stylesheet" href="assets/css/modern-template.css">
    <link rel="stylesheet" href="assets/css/style-modern.css">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <!-- Modern Header -->
    <header class="navbar">
        <div class="logo">
            <div class="logo-icon">
                <i class="fa-solid fa-hospital"></i>
            </div>
            <span>Clinic & Medical Services</span>
        </div>
        <nav class="navbar-right">
            <span class="user-info">
                <i class="fa-solid fa-user-circle"></i> Welcome, User
            </span>
            <a href="logout.php" class="logout-btn">
                <i class="fa-solid fa-sign-out-alt"></i> Logout
            </a>
        </nav>
    </header>
    
    <div class="container">
        <!-- Modern Alert -->
        <div class="alert alert-success">
            <i class="fa-solid fa-check-circle"></i>
            <span>Data saved successfully!</span>
        </div>
        
        <!-- Modern Button -->
        <div class="mb-4">
            <button class="btn btn-primary">
                <i class="fa-solid fa-plus"></i> Add New Incident
            </button>
        </div>
        
        <!-- Modern Table -->
        <table class="table">
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Date</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>Test Incident</td>
                    <td>2026-03-05</td>
                    <td><a href="#">View</a> | <a href="#">Edit</a></td>
                </tr>
            </tbody>
        </table>
    </div>
</body>
</html>
```

---

## Common Class Name Changes

| Old Class | New Class | Use Case |
|-----------|-----------|----------|
| `.btn-default` | `.btn.btn-primary` | Primary action buttons |
| `.form-control` | `.form-input` | Text inputs, selects, textareas |
| `.card-header` | `.card .card-header` | Card headers |
| `.alert-danger` | `.alert.alert-danger` | Error messages |
| `.badge-success` | `.text-success` | Status badges |
| `.table-striped` | `.table` | Tables (striped by default) |
| `.btn-sm` | `.btn` | Buttons (sizing handled by padding) |
| `.text-muted` | `.text-muted` | Muted text |

---

## CSS Variable Reference

```css
/* Colors */
--primary: #16a34a
--primary-dark: #15803d
--danger-color: #dc2626
--warning-color: #f59e0b
--info-color: #0891b2

/* Backgrounds */
--primary-bg: #f0fdf4
--primary-bg-light: #dcfce7

/* Text */
--text-color: #374151
--muted-text: #6b7280

/* Spacing */
--space-4: 16px
--space-5: 20px
--space-6: 24px

/* Shadows */
--shadow-md: 0 4px 6px rgba(0, 0, 0, 0.1)
--shadow-lg: 0 10px 15px rgba(0, 0, 0, 0.1)

/* Transitions */
--transition: all 0.3s ease
```

---

## Testing Checklist

After implementing the new design on a page, verify:

- [ ] Header displays correctly with green gradient
- [ ] All buttons have proper styling and hover effects
- [ ] Form inputs have green borders and focus states
- [ ] Cards have 2px green borders and shadows
- [ ] Tables have alternating row colors
- [ ] Alerts display with appropriate colors
- [ ] Page is responsive on mobile (use browser dev tools)
- [ ] Icons are displaying correctly (Font Awesome)
- [ ] Text uses Inter font (check in Inspector)
- [ ] Colors match the design palette

---

## Files to Reference

1. **Design System Documentation**: `DESIGN_SYSTEM.md`
2. **Components Reference Page**: `COMPONENTS_REFERENCE.html` (Open in browser)
3. **Modern CSS Template**: `assets/css/modern-template.css`
4. **Main Styles**: `assets/css/style-modern.css`
5. **Theme Variables**: `assets/css/theme.css`

---

## Need Help?

### View the Live Component Library
Open `COMPONENTS_REFERENCE.html` in your browser to see:
- All available buttons
- Form input examples
- Card layouts
- Table examples
- Alert styles
- Color palette
- Typography samples

### Check Existing Updated Pages
Look at the following pages for implementation examples:
- Dashboard pages (if updated)
- Module templates
- Any page using the modern CSS

---

## Rollback Instructions

If you need to revert to old styling:

1. Remove new CSS links:
```html
<link rel="stylesheet" href="assets/css/modern-template.css">
<link rel="stylesheet" href="assets/css/style-modern.css">
```

2. Restore old CSS links:
```html
<link rel="stylesheet" href="assets/css/style.css?v=2">
<link rel="stylesheet" href="assets/css/template.css">
```

3. Revert HTML class names to old names

---

## Future Updates

As the design system evolves:
- Check `DESIGN_SYSTEM.md` for updates
- New components will be added to `COMPONENTS_REFERENCE.html`
- CSS variables in `modern-template.css` will be updated
- Notification will be provided when major changes occur

---

## Version History

**v2.0** (March 2026) - Current
- Green color palette (#16a34a)
- Inter font family
- Modern animations and transitions
- Responsive design
- Complete component library

**v1.0** (Previous)
- Legacy design system

---

**Implementation Date**: March 2026  
**Last Updated**: March 5, 2026  
**Maintained By**: Clinic & Medical Services Team
