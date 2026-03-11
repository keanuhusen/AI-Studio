# Architecture Reference

This file defines the technical architecture, engineering standards, repo conventions, and implementation expectations for this project.

All AI agents must read this file before proposing or implementing technical changes.

---

## 1) Project Overview

### What this repository is

<Describe what this repo does in one or two paragraphs.>

Example:
This repository powers the public-facing Highlands College website. It includes marketing pages, program pages, blog/content pages, forms, and CMS-managed content. The site is optimized for conversion, accessibility, performance, and long-term maintainability for a small internal digital team.

### Primary technical goals

- Maintain a clean and scalable codebase
- Support non-technical content editors where possible
- Prioritize accessibility and performance
- Reduce fragile one-off implementations
- Prefer reusable systems over page-specific hacks

### Non-goals

- Do not over-engineer small features
- Do not introduce unnecessary dependencies
- Do not rebuild working core architecture without a strong reason
- Do not create duplicate systems that compete with existing patterns

---

## 2) Repo Structure

Document the major folders and their purpose.

Example:

```txt
/app
  Next.js app routes, layouts, pages, route groups

/components
  Shared UI components

/features
  Feature-specific components and logic grouped by domain

/lib
  Utilities, helpers, shared services, low-level functions

/hooks
  Reusable React hooks

/styles
  Global styles, tokens, theme files

/public
  Static assets

/payload
  Payload CMS config, collections, globals, fields

/tests
  Automated tests

/docs
  Human-readable supporting documentation
```
