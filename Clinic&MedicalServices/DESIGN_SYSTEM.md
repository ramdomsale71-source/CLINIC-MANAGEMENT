# Clinic & Medical Services - Modern Design System 2026

## Overview
This document outlines the modern design system based on the professional enrollment system template. All colors, fonts, animations, and components have been standardized across the system.

---

## 1. COLOR PALETTE

### Primary Colors
- **Primary Green**: `#16a34a` (Main brand color)
- **Primary Dark Green**: `#15803d` (Darker shade for hover/active states)
- **Primary Light Green**: `#86efac` (Light accent)
- **Primary Background**: `#f0fdf4` (Light green background)
- **Primary Light Background**: `#dcfce7` (Lighter green background)

### Semantic Colors
- **Success**: `#16a34a` (Same as primary)
- **Danger/Error**: `#dc2626` (Red)
- **Warning**: `#f59e0b` (Yellow/Orange)
- **Warning Light**: `#fef3c7` (Light yellow)
- **Info**: `#0891b2` (Cyan)
- **Info Light**: `#cffafe` (Light cyan)

### Gray Scale
- **Gray 50**: `#f9fafb`
- **Gray 100**: `#f3f4f6`
- **Gray 200**: `#e5e7eb`
- **Gray 300**: `#d1d5db`
- **Gray 400**: `#9ca3af`
- **Gray 500**: `#6b7280`
- **Gray 600**: `#4b5563`
- **Gray 700**: `#374151`
- **Gray 800**: `#1f2937`
- **Gray 900**: `#111827`

### How to Use CSS Variables
```css
/* In your CSS, use these variables */
background: var(--primary);           /* #16a34a */
color: var(--primary-dark);           /* #15803d */
border-color: var(--danger-color);    /* #dc2626 */
```

---

## 2. TYPOGRAPHY

### Font Family
- **Primary Font**: `Inter` (from Google Fonts)
- **Fallback**: `-apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif`

### Font Weights
- **300** - Light (rare)
- **400** - Regular (body text)
- **500** - Medium (regular UI text)
- **600** - Semibold (labels, secondary headings)
- **700** - Bold (headings, important text)
- **800** - Extra Bold (strong headings, logo)

### Font Sizes
```css
h1 { font-size: 32px; font-weight: 800; }  /* Main titles */
h2 { font-size: 28px; font-weight: 700; }  /* Section titles */
h3 { font-size: 24px; font-weight: 700; }  /* Subsection titles */
h4 { font-size: 20px; font-weight: 700; }  /* Box titles */
h5 { font-size: 18px; font-weight: 700; }
h6 { font-size: 16px; font-weight: 700; }
p { font-size: 14px; font-weight: 400; }   /* Body text */
label { font-size: 14px; font-weight: 600; /* Form labels */
small { font-size: 12px; }                  /* Captions, hints */
```

### Import in HTML
```html
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

<style>
  * { font-family: 'Inter', sans-serif; }
</style>
```

---

## 3. SPACING SYSTEM

All spacing uses a consistent scale based on 4px increments:

```css
--space-1: 4px
--space-2: 8px
--space-3: 12px
--space-4: 16px
--space-5: 20px
--space-6: 24px
--space-8: 32px
--space-10: 40px
```

### Common Applications
- **Paragraph margins**: `var(--space-4)` (16px)
- **Section padding**: `var(--space-6)` (24px)
- **Component spacing**: `var(--space-4)` to `var(--space-6)`
- **Grid gaps**: `var(--space-6)` (24px)

---

## 4. SHADOWS

```css
--shadow-sm: 0 1px 2px 0 rgba(0, 0, 0, 0.05);
--shadow-md: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
--shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
--shadow-xl: 0 20px 25px -5px rgba(0, 0, 0, 0.1);
--shadow-2xl: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
```

### Usage
```html
<!-- Cards should use shadow-md -->
<div class="card" style="box-shadow: var(--shadow-md);">
  Content
</div>

<!-- On hover, upgrade to shadow-lg -->
<div class="card:hover" style="box-shadow: var(--shadow-lg);">
  Content
</div>
```

---

## 5. BORDER RADIUS

Consistent rounding across components:

```css
--border-radius-sm: 4px       /* Rarely used */
--border-radius-md: 8px       /* Form inputs, small buttons */
--border-radius-lg: 12px      /* Cards, medium buttons, boxes */
--border-radius-xl: 16px      /* Large cards, modals */
--border-radius-2xl: 20px     /* Extra large components */
--border-radius-3xl: 24px     /* Very large components */
```

---

## 6. ANIMATIONS & TRANSITIONS

### Standard Transitions
```css
--transition-fast: 0.15s ease;
--transition-base: 0.3s ease;
--transition-slow: 0.6s ease-out;
```

### Predefined Animations

#### Fade In
```css
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(10px); }
    to { opacity: 1; transform: translateY(0); }
}

/* Apply to cards */
.card { animation: fadeIn var(--transition-base); }
```

#### Slide Down (for header)
```css
@keyframes slideDown {
    from { transform: translateY(-100%); opacity: 0; }
    to { transform: translateY(0); opacity: 1; }
}

/* Apply to navbar */
header { animation: slideDown var(--transition-slow); }
```

#### Slide In (for alerts)
```css
@keyframes slideIn {
    from { transform: translateX(-20px); opacity: 0; }
    to { transform: translateX(0); opacity: 1; }
}

/* Apply to alerts */
.alert { animation: slideIn var(--transition-base); }
```

#### Float (for background patterns)
```css
@keyframes float {
    0%, 100% { transform: translate(0, 0) rotate(0deg); }
    33% { transform: translate(30px, -30px) rotate(120deg); }
    66% { transform: translate(-20px, 20px) rotate(240deg); }
}
```

### Button Hover Animation
```css
.btn:hover:not(:disabled) {
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(22, 163, 74, 0.3);
}
```

---

## 7. COMPONENT STYLING

### Buttons

#### Primary Button
```html
<button class="btn btn-primary">
    <i class="fa-solid fa-save"></i> Save
</button>

<style>
.btn-primary {
    background: var(--primary);
    color: white;
    padding: 12px 28px;
    border-radius: 8px;
    border: 2px solid var(--primary);
    min-height: 44px;
}

.btn-primary:hover {
    background: var(--primary-dark);
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(22, 163, 74, 0.3);
}
</style>
```

#### Outline Button
```html
<button class="btn btn-outline">
    <i class="fa-solid fa-download"></i> Export
</button>

<style>
.btn-outline {
    background: var(--primary-bg);
    color: var(--primary);
    border: 2px solid var(--primary);
    padding: 12px 28px;
    border-radius: 8px;
}

.btn-outline:hover {
    background: var(--primary-bg-light);
}
</style>
```

#### Danger Button
```html
<button class="btn btn-danger">
    <i class="fa-solid fa-trash"></i> Delete
</button>

<style>
.btn-danger {
    background: #fee2e2;
    color: #dc2626;
    border: 2px solid #dc2626;
}

.btn-danger:hover {
    background: #fecaca;
}
</style>
```

### Form Inputs

```html
<div class="form-group">
    <label for="email">Email Address</label>
    <input 
        type="email" 
        id="email" 
        class="form-input"
        placeholder="your@email.com"
    >
</div>

<style>
.form-input {
    width: 100%;
    padding: 12px 16px;
    border: 2px solid var(--primary);
    border-radius: 8px;
    font-size: 14px;
    min-height: 44px;
}

.form-input:focus {
    border-color: var(--primary-dark);
    box-shadow: 0 0 0 4px rgba(22, 163, 74, 0.1);
    background: var(--primary-bg);
}

.form-input.error {
    border-color: var(--danger-color);
    background: #fee2e2;
}
</style>
```

### Cards

```html
<div class="card">
    <h3>Card Title</h3>
    <p>Card content goes here...</p>
</div>

<style>
.card {
    background: white;
    border: 2px solid var(--primary);
    border-radius: 12px;
    padding: 24px;
    box-shadow: var(--shadow-md);
    animation: fadeIn var(--transition-base);
}

.card:hover {
    box-shadow: var(--shadow-lg);
    transform: translateY(-2px);
}

.card h3 {
    border-bottom: 3px solid var(--primary);
    padding-bottom: 12px;
    margin-bottom: 20px;
}
</style>
```

### Tables

```html
<table class="table">
    <thead>
        <tr>
            <th>Name</th>
            <th>Email</th>
            <th>Action</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <td>John Doe</td>
            <td>john@example.com</td>
            <td><a href="#">Edit</a> | <a href="#">Delete</a></td>
        </tr>
    </tbody>
</table>

<style>
.table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0;
    border: 2px solid var(--primary);
    border-radius: 8px;
    overflow: hidden;
    background: white;
}

.table th {
    background: var(--primary-bg-light);
    border-bottom: 2px solid var(--primary);
    padding: 16px;
    font-weight: 700;
    color: var(--primary);
    text-transform: uppercase;
    font-size: 13px;
}

.table td {
    border-bottom: 1px solid var(--gray-200);
    padding: 16px;
}

.table tbody tr:nth-child(even) {
    background: var(--primary-bg);
}

.table tbody tr:hover {
    background: var(--primary-bg-light);
}
</style>
```

### Alerts

```html
<div class="alert alert-success">
    <i class="fa-solid fa-check-circle"></i>
    <span>Operation completed successfully!</span>
</div>

<div class="alert alert-danger">
    <i class="fa-solid fa-exclamation-circle"></i>
    <span>An error occurred. Please try again.</span>
</div>

<style>
.alert {
    padding: 16px 20px;
    border-radius: 8px;
    border-left: 4px solid;
    display: flex;
    align-items: center;
    gap: 12px;
    animation: slideIn var(--transition-base);
}

.alert-success {
    background: var(--primary-bg-light);
    border-left-color: var(--primary);
    color: #14532d;
}

.alert-danger {
    background: #fee2e2;
    border-left-color: var(--danger-color);
    color: #7f1d1d;
}
</style>
```

### Navigation Header

```html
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
        <button class="logout-btn">
            <i class="fa-solid fa-sign-out-alt"></i> Logout
        </button>
    </nav>
</header>

<style>
header, .navbar {
    background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
    backdrop-filter: blur(10px);
    box-shadow: 0 8px 32px rgba(22, 163, 74, 0.3);
    position: sticky;
    top: 0;
    z-index: 100;
    padding: 1rem 2rem;
    display: flex;
    align-items: center;
    justify-content: space-between;
    color: white;
    min-height: 64px;
}

.logo {
    display: flex;
    align-items: center;
    gap: 12px;
    font-size: 1.5rem;
    font-weight: 800;
}

.logo-icon {
    width: 44px;
    height: 44px;
    background: linear-gradient(135deg, #86efac, #dcfce7);
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    color: var(--primary);
    font-size: 24px;
}

.logout-btn {
    background: rgba(255, 255, 255, 0.2);
    color: white;
    padding: 10px 20px;
    border-radius: 6px;
    border: 1px solid rgba(255, 255, 255, 0.5);
    cursor: pointer;
}

.logout-btn:hover {
    background: rgba(255, 255, 255, 0.3);
    transform: translateY(-2px);
}
</style>
```

---

## 8. HOW TO UPDATE EXISTING PAGES

### Step 1: Update HTML Head
Add the new CSS files and Google Fonts:

```html
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Page Title</title>
    
    <!-- Import Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    
    <!-- Modern CSS Files -->
    <link rel="stylesheet" href="assets/css/modern-template.css">
    <link rel="stylesheet" href="assets/css/style-modern.css">
    
    <!-- Font Awesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
```

### Step 2: Update Common Classes
Replace old class names with new ones:

**Old → New**
```
btn-default → btn btn-primary
btn-info → btn btn-info
badge-primary → text-primary
alert-info → alert alert-info
form-control → form-input
card-header → card card-header
```

### Step 3: Update Color Variables
If you have custom CSS, use the CSS variables:

```css
/* OLD WAY */
color: #2E6F40;
background: #f5f0e8;

/* NEW WAY */
color: var(--primary);
background: var(--primary-bg);
```

### Step 4: Apply Consistent Spacing
Use the spacing system instead of arbitrary margins:

```css
/* OLD WAY */
margin: 20px;
padding: 15px;

/* NEW WAY */
margin: var(--space-5);       /* 20px */
padding: var(--space-4);      /* 16px */
```

---

## 9. RESPONSIVE BREAKPOINTS

The design system is mobile-first with these standard breakpoints:

```css
/* Mobile (default) */
/* No breakpoint needed */

/* Tablet */
@media (min-width: 768px) {
    /* Tablet styles */
}

/* Desktop */
@media (min-width: 1024px) {
    /* Desktop styles */
}

/* Large Desktop */
@media (min-width: 1280px) {
    /* Large desktop styles */
}
```

---

## 10. FILE ORGANIZATION

```
assets/
├── css/
│   ├── modern-template.css    /* Core template (comprehensive) */
│   ├── style-modern.css       /* Dashboard & common components */
│   ├── theme.css              /* Color & global theme */
│   └── [old files - deprecated]
├── js/
│   ├── main.js
│   ├── form-validator.js
│   └── table-manager.js
└── fonts/
    └── inter/                 /* Optional: local font files */
```

### Include in All Pages
```html
<link rel="stylesheet" href="assets/css/modern-template.css">
<link rel="stylesheet" href="assets/css/style-modern.css">
```

---

## 11. QUICK REFERENCE GUIDE

### Common Classes

```css
/* Colors */
.text-primary        /* Green text */
.text-danger         /* Red text */
.text-warning        /* Orange text */
.text-muted          /* Gray text */

.bg-white            /* White background */
.bg-light            /* Light gray background */
.bg-primary-light    /* Light green background */

/* Spacing */
.mt-1, .mt-2, .mt-3  /* Margin top */
.mb-1, .mb-2, .mb-3  /* Margin bottom */
.p-1, .p-2, .p-3     /* Padding */

/* Layout */
.flex                /* display: flex */
.flex-center         /* Centered flex */
.text-center         /* Centered text */

/* Utilities */
.hidden              /* display: none */
.show                /* display: block */
.rounded             /* Border radius */
.shadow              /* Box shadow */
.font-bold           /* Bold text */
```

---

## 12. CUSTOMIZATION TIPS

### Change Primary Color
Update the CSS variable in your stylesheet:

```css
:root {
    --primary: #your-color;
    --primary-dark: #darker-shade;
    --primary-light: #lighter-shade;
    --primary-bg: #very-light-shade;
}
```

### Add Custom Animations
Extend the @keyframes in modern-template.css:

```css
@keyframes customAnimation {
    from { /* start state */ }
    to { /* end state */ }
}

.my-element {
    animation: customAnimation var(--transition-base);
}
```

---

## 13. BROWSER SUPPORT

This design system is compatible with:
- Chrome/Edge 88+
- Firefox 87+
- Safari 14+
- Mobile browsers (iOS Safari 14+, Chrome Mobile)

---

## 14. CONTACT & UPDATES

For design system updates, refer to:
- `modern-template.css` - Core design system
- `style-modern.css` - Component library
- This documentation - `DESIGN_SYSTEM.md`

Last Updated: March 2026
Version: 2.0
