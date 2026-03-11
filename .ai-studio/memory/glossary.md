# Project Glossary

This file defines official terminology used in this project.

Agents must use these terms consistently.

---

## Product Terms

### User

A person interacting with the system.

### Admin

A user with elevated permissions who can manage content or settings.

### Student

A user enrolled in a program.

### Visitor

A non-authenticated website user.

---

## Marketing Terms

### RFI (Request for Information)

A form submission where a prospective student asks for more information about the college.

### Conversion

A user completing a key action such as:

- submitting an RFI
- applying to the college
- creating an account

### CTA (Call to Action)

A button or link encouraging a user action.

Examples:

- Apply Now
- Request Info
- Schedule Visit

---

## Technical Terms

### Component

A reusable UI element in the frontend.

Examples:

- Button
- Card
- FormField
- Modal

### API Endpoint

A server route used to send or receive data.

Example:
`/api/forms/submit`

### Database Record

A stored data object in the database.

---

## UX Terms

### Empty State

The UI shown when no data exists.

Example:
"No courses available yet."

### Loading State

UI shown while waiting for data.

### Error State

UI shown when something fails.

---

## Accessibility Terms

### WCAG

Web Content Accessibility Guidelines.

### Focus State

The visible indicator of which element is currently selected via keyboard navigation.

---

## Reserved Naming Conventions

These naming patterns should be followed:

Frontend Components
PascalCase
Example: `CourseCard`

Database Fields
snake_case
Example: `created_at`

API Routes
kebab-case
Example: `/api/course-catalog`

Environment Variables
UPPERCASE_WITH_UNDERSCORES
Example: `DATABASE_URL`
