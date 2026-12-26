# PlayBook Website: Project Plan

## 1. Overview

A simple website for sharing playbook manuals with IT support teams. It starts with the IT helpdesk and should scale to other teams and operations departments.

**Approach:** keep it simple first, leave room to improve, and build step by step.

## 2. Tech Stack

| Layer | Choice |
|---|---|
| Frontend | React, Redux Toolkit, feature-based architecture |
| Backend | Spring Boot (REST API) |
| Database | PostgreSQL |
| File storage | Disk or object storage (e.g. MinIO); only file details and paths go in the database |
| Tools | Postman (API testing), Docker, GitHub |

## 3. Roles and Access

| Role | Can do |
|---|---|
| Super Admin | Manage everything, including users and their access levels |
| Admin / Team Lead | Create, edit, delete and approve articles for their own team; manage tags |
| User | View articles; submit requests for new articles or changes |

- Each user belongs to a **department** (e.g. IT, Store Operations) and a **team** (e.g. Helpdesk Support, Tech Support).
- Article visibility: **team only**, **department** or **everyone**.
- Permissions are checked on the server, not only hidden in the UI.

## 4. Articles

- **Categories:** Incident, Request, Procedure
- **Tags:** grouped, and shared across categories
    - Tag groups (general): Network, In-house, Hardware, Security, Profile
    - Tags (specific): Email Client, Application Issues, Installation
    - Admins add and delete them
- **Lifecycle:** Draft → Pending review → Published → Archived
- **Tracking:** author, last updated by, review date
- **Links:** manual (author or lead), later also suggested by shared tags
- **Attachments:** images, documents, video
- **Export:** printable Word copy
- **Search:** keyword search with category and tag filters (PostgreSQL full-text search)

## 5. Security Basics (from day one)

- Secure login with hashed passwords
- Role and visibility checks on every request
- Upload validation (file type and size)
- Input validation and sanitized article content
- Secrets kept out of GitHub

## 6. Build Order

### Version 1: Core
- [ ] Database design
- [ ] Project setup (React, Spring Boot, PostgreSQL, Docker, GitHub)
- [ ] Login and roles
- [ ] Departments and teams
- [ ] Article create, view, edit, delete with visibility levels
- [ ] Categories and tags
- [ ] Search

### Version 2: Workflow and files
- [ ] Request and approval workflow
- [ ] Image and document uploads
- [ ] Word export
- [ ] Manually linked articles

### Version 3: Extras
- [ ] Dashboard (most viewed, most contributed, totals per category)
- [ ] Tag-based related articles
- [ ] Video uploads
- [ ] Email notifications
- [ ] Data export (CSV, XLSX)
- [ ] Redis caching, only if a real slowdown is measured

**Note:** Version 1 has no approval workflow yet, so only Team Leads and Super Admins write articles, and they publish directly.

## 7. Open Decisions

- [ ] UI design
- [ ] What to call the "articles"
- [ ] Who approves articles visible to everyone (team lead or Super Admin)
