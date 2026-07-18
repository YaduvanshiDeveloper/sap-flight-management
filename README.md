# SAP Flight Management System

A modern SAP RAP (RESTful ABAP Programming Model) application developed using **SAP ABAP Cloud** following **SAP Clean Core** principles.

This project demonstrates end-to-end development of a Flight Management application using CDS View Entities, Behavior Definitions, OData V4, and SAP Fiori Elements.

---

# Overview

The SAP Flight Management System is built to manage flight information using the latest SAP ABAP Cloud development model.

The project covers the complete RAP development flow, including:

- Database Table
- CDS View Entity
- Projection View
- Metadata Extension
- Behavior Definition
- Behavior Implementation
- Service Definition
- Service Binding
- Fiori Elements Application
- RAP Determinations
- RAP Validations

---

# Features

- Flight Management
- CRUD Operations
- Draft Enabled RAP Application
- Automatic Flight Status Determination
- Price Validation
- Source and Destination Airport Validation
- OData V4 Service
- SAP Fiori Elements UI
- Clean Core Development
- Object-Oriented ABAP
- Open SQL
- ABAP Dictionary Objects

---

# Business Rules

### Automatic Status Determination

When a new flight is created, the application automatically sets:

```text
Status = Scheduled
```

using a RAP Determination.

---

### Price Validation

The application prevents saving a flight when:

```text
Price <= 0
```

Error Message:

```text
Price must be greater than zero
```

---

### Airport Validation

The application prevents saving a flight when:

```text
Source Airport = Destination Airport
```

Error Message:

```text
Source and Destination Airport cannot be the same
```

---

# Technologies Used

- SAP ABAP Cloud
- SAP RAP (RESTful ABAP Programming Model)
- CDS View Entities
- Object-Oriented ABAP
- Open SQL
- SAP Fiori Elements
- OData V4
- Eclipse ADT
- SAP BTP ABAP Environment
- Git
- GitHub
- abapGit

---

# RAP Components

- Database Table
- Root CDS View Entity
- Projection CDS View
- Metadata Extension
- Behavior Definition
- Behavior Implementation
- Service Definition
- Service Binding
- OData V4 Service
- Draft Handling

---

# Skills Demonstrated

- SAP ABAP Cloud Development
- RAP Managed Business Objects
- CDS Data Modeling
- RAP Determinations
- RAP Validations
- Draft Handling
- OData V4 Service Development
- SAP Fiori Elements
- Open SQL
- Object-Oriented ABAP
- Git Version Control using abapGit

---

# Development Environment

- SAP BTP ABAP Trial Environment
- Eclipse ADT
- GitHub
- abapGit

---

# Repository Structure

```text
src
├── Database Table
├── CDS View Entities
├── Projection View
├── Metadata Extension
├── Behavior Definition
├── Behavior Implementation
├── Service Definition
├── Service Binding
├── OData V4 Service
└── Classes
```

---

# Project Workflow

```text
Database Table
        │
        ▼
Root CDS View Entity
        │
        ▼
Projection View
        │
        ▼
Behavior Definition
        │
        ▼
Behavior Implementation
        │
        ▼
Service Definition
        │
        ▼
Service Binding
        │
        ▼
SAP Fiori Elements UI
```

---

# Author

**Aman Yadav**

SAP Certified Associate – Back-End Developer – ABAP Cloud

---

# GitHub

https://github.com/YaduvanshiDeveloper

---

# LinkedIn

https://www.linkedin.com/in/aman721663

---

# Repository

https://github.com/YaduvanshiDeveloper/sap-flight-management

---

# License

This project is created for learning, portfolio, and interview demonstration purposes.
