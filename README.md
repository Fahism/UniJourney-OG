# UniJourney – Enterprise Study Abroad CRM

**[🚀 Live Demo](https://uni-journey.vercel.app/)**

**UniJourney** is a robust, multi-tenant Customer Relationship Management (CRM) platform engineered specifically for study abroad and immigration agencies. It streamlines lead management, university partnerships, student applications, and document processing under a strict Role-Based Access Control (RBAC) architecture.

---

## 📸 Demo Gallery

### 1. Modern Authentication
Clean, secure login and registration flow for team members.
![Login Screen](screenshots/login.png)
![Signup Screen](screenshots/signup.png)

### 2. Advanced Analytics Dashboard
A high-level view of conversion rates, active applications, and team performance metrics.
![Dashboard Preview](screenshots/dashboard.png)

### 2. Lead Management Pipeline
A centralized pipeline for tracking student progress from initial inquiry to final visa approval.
![Pipeline](screenshots/pipeline.png)

### 3. Multi-Tenant Role Security
Administrative settings to securely invite team members and restrict data access based on their specific jurisdiction.
![Settings & Security](screenshots/settings.png)

### 4. University & Document Management
Streamlined tracking of partner universities, document verification status, and pending deadlines.
![Universities & Documents](screenshots/universities.png)

---

## 🏗️ Technical Architecture

UniJourney implements a true **Multi-Tenant Architecture** leveraging strict Row-Level Security (RLS) policies to ensure absolute data isolation between different tenant organizations.

```mermaid
graph TD
    A[Client Application - Next.js] --> B{Authentication Middleware}
    B -- Valid Session --> C[Supabase Auth Service]
    C --> D{Role & Tenant Evaluator}
    D -- Inject Tenant ID --> E[(PostgreSQL Database)]
    
    subgraph Data Isolation Layer
        E --> F[Leads Table - RLS]
        E --> G[Applications Table - RLS]
        E --> H[Documents Table - RLS]
    end
    
    F --> I[Admin View - All Data]
    F --> J[Counselor View - Scoped Data]
```

---

## 🚀 Key Features

### 1. Multi-Tenant Data Isolation
- Designed for B2B scale. Multiple agencies can use the platform concurrently, with database-level isolation ensuring that cross-tenant data leaks are mathematically impossible.
- Every read, write, update, and delete operation is strictly scoped by a secure `tenant_id` attached to the user's authenticated session.

### 2. Enterprise Role-Based Access Control (RBAC)
- **Admins & Branch Managers:** Full visibility into organizational performance, overarching lead metrics, and team management.
- **Counselors & Processing Officers:** Scoped visibility restricted only to their personally assigned students. They cannot export bulk CSV data or modify global university partner statuses, protecting sensitive PII and business relationships.

### 3. Unified Sales Pipeline
- Visual stage tracking from "New Lead" to "Visa Filed" to "Converted".
- Automated calculation of conversion probabilities and dynamic win-rate metrics.

### 4. Secure Document Handling
- Sensitive user uploads (passports, transcripts, financial documents) are processed securely.
- Access to these documents is governed by temporary signed URLs and strict authorization checks to prevent unauthorized viewing.

---

## 🛠️ Tech Stack

- **Frontend:** Next.js 14, React, Tailwind CSS, Shadcn UI
- **Backend:** Supabase (PostgreSQL)
- **Security:** Supabase Row Level Security (RLS), Server-Side Middleware Guards
- **Testing:** Playwright (End-to-End Test Suite)
- **Deployment:** Vercel

---

## 📝 Note on Source Code
This repository is for **showcase purposes only**. The source code for UniJourney is proprietary intellectual property and is not available as open source.

---

© 2026 UniJourney Team. All Rights Reserved.
