# SkillSwap — Community Skill Exchange Platform

A peer-to-peer skill exchange platform where skills are currency. Users list what they can teach, browse what others offer, and transact through a virtual credit economy — no money involved.

---

# Project Type

**Full-Stack Monolithic Web Application**  
Java EE / Spring MVC / Server-Side Rendered JSP

---

# Project Status

## Experimental Prototype / Learning-Oriented Build

This project represents a complete, working full-stack system built for learning and portfolio purposes. It is not hardened for production deployment.

A detailed list of known limitations and planned improvements is documented below.

---

# About The Project

SkillSwap is a community platform that solves a simple but underexplored problem:

Most people have valuable skills they can teach and valuable skills they want to learn, but lack a structured way to connect and exchange them without money.

The platform works on a virtual credit economy.

- Every new user receives **50 starter credits**
- Teaching a skill earns **25 credits**
- Rejected exchanges deduct **5 credits**
- Credits allow indirect skill exchanges instead of strict barter systems

This economy incentivizes teaching, creates a self-sustaining community loop, and is tracked through a per-user credit ledger.

From an engineering standpoint, this project covers the complete request lifecycle of a Java web application:

- Spring MVC request routing
- Hibernate ORM persistence
- MySQL relational schema design
- JSP server-side rendering
- Session-based authentication
- Multi-role architecture
- Exchange state machine modeling

---

# Why I Built This

I built SkillSwap to develop a practical, end-to-end understanding of the Java Spring ecosystem.

The goal was not to ship a SaaS product but to understand the architectural decisions behind enterprise Java systems.

Key areas explored:

- DispatcherServlet request routing
- Hibernate session lifecycle
- Multi-role authentication
- Credit ledger modeling
- Layered architecture design
- Real engineering tradeoffs beyond CRUD applications

---

# Features

## Core Features

- User registration with skill profiles
- Skill browsing system
- Exchange request workflow
- Exchange lifecycle management
- Virtual credit economy
- Credit ledger tracking
- Ratings & reviews
- User dashboard
- Password management

---

## Admin Features

- Dedicated admin dashboard
- User management
- Skill moderation
- Exchange monitoring
- Ratings management
- Credit analytics
- Client-side table filtering

---

## Engineering Features

- Multi-role session authentication
- Hibernate ORM integration
- HQL parameterized queries
- Enum-based state management
- DAO architecture
- MVC view resolution

---

## Frontend Features

- Responsive multi-page layout
- SPA-style dashboard sections
- Skill tag suggestion system
- Password strength validation
- Scroll animations
- Mobile-responsive sidebar navigation

---

# Tech Stack

## Backend

| Technology | Version | Purpose |
|---|---|---|
| Java | 8+ | Primary language |
| Spring MVC | 5.2.4 | MVC framework |
| Spring ORM | 5.2.3 | Hibernate integration |
| Spring Context | 5.2.3 | IoC container |
| Hibernate Core | 5.4.2 | ORM & persistence |
| Servlet API | 3.0.1 | Servlet support |

---

## Database

| Technology | Version | Purpose |
|---|---|---|
| MySQL | 8.0 | Relational database |
| MySQL Connector/J | 8.0.33 | JDBC driver |

---

## Frontend

| Technology | Purpose |
|---|---|
| JSP | Server-side rendering |
| HTML5 / CSS3 | Styling & layout |
| Vanilla JavaScript | Frontend interactions |
| Font Awesome | Icons |
| Google Fonts | Typography |


---

# Architecture

## High-Level Architecture

```text
Browser
   ↓
Apache Tomcat
   ↓
DispatcherServlet
   ↓
Controllers
   ↓
DAO Layer
   ↓
Hibernate ORM
   ↓
MySQL Database

```

---

# Request Lifecycle

```text
HTTP Request
    ↓
DispatcherServlet
    ↓
@Controller Route Match
    ↓
DAO / Hibernate Query
    ↓
MySQL Database
    ↓
Model Population
    ↓
JSP Rendering
    ↓
HTTP Response
```

---

# Exchange State Machine

```text
PENDING
   ├── ACCEPTED
   └── REJECTED
```

---

# Database Schema

## Users Table

```sql
users (
    id BIGINT PK AUTO_INCREMENT,
    name VARCHAR NOT NULL,
    email VARCHAR UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    password VARCHAR NOT NULL,
    address TEXT,
    bio VARCHAR(500),
    skillsOffered VARCHAR,
    skillsNeeded VARCHAR,
    role ENUM(ADMIN, USER),
    status ENUM(ACTIVE, PENDING, BLOCKED)
)
```

---

## Skills Table

```sql
skills (
    id BIGINT PK,
    userId BIGINT,
    skillName VARCHAR NOT NULL,
    category VARCHAR NOT NULL,
    description VARCHAR(500),
    location VARCHAR,
    availability BOOLEAN,
    createdDate DATE
)
```

---

## Exchanges Table

```sql
exchanges (
    id BIGINT PK,
    fromUserId BIGINT,
    toUserId BIGINT,
    skillOfferedId BIGINT,
    skillRequestedId BIGINT,
    status ENUM(PENDING, ACCEPTED, REJECTED, COMPLETED),
    exchangeDate DATE,
    localCreditsUsed INT
)
```

---

# Folder Structure

```text
SkillExchange/
├── pom.xml
├── src/
│   └── main/
│       ├── java/
│       │   └── com/heramb/
│       │       ├── controller/
│       │       ├── dao/
│       │       ├── model/
│       │       └── enums/
│       └── webapp/
│           └── WEB-INF/
│               └── views/
└── target/
```

---

# Installation & Setup

## Prerequisites

- Java 8+
- Maven 3.6+
- Apache Tomcat 7/8
- MySQL 8.0

---

## Database Setup

```sql
CREATE DATABASE skillexchange;
USE skillexchange;
```

Tables are auto-created using Hibernate.

---

## Configuration

Edit:

```text
src/main/java/config.xml
```

```xml
<property name="url" value="jdbc:mysql://localhost:3306/skillexchange" />
<property name="username" value="YOUR_MYSQL_USERNAME" />
<property name="password" value="YOUR_MYSQL_PASSWORD" />
```

---

## Build & Deploy

```bash
# Clone repository
git clone https://github.com/Heramb1221/skillswap-community-platform

cd skillswap-community-platform

# Build WAR
mvn clean package

# Deploy WAR
cp target/SkillExchange.war $TOMCAT_HOME/webapps/

# Start Tomcat
$TOMCAT_HOME/bin/startup.sh
```

---

# Default Admin Access

```text
Email: admin@gmail.com
Password: admin123
```

> Change these credentials before deployment.

---

# Usage

## User Flow

1. Register
2. Login
3. Browse skills
4. Send exchange requests
5. Accept/reject requests
6. Earn/spend credits
7. Leave ratings

---

## Admin Flow

1. Login as admin
2. Access admin dashboard
3. Monitor users
4. Manage exchanges
5. View ratings & credits

---

# API Routes

| Method | Route | Description |
|---|---|---|
| GET | / | Landing page |
| GET | /login | Login page |
| POST | /loginUser | User login |
| POST | /AdminLogin | Admin login |
| GET | /registration | Registration page |
| POST | /registerUser | Register user |
| GET | /userDashboard | User dashboard |
| POST | /sendExchangeRequest | Create exchange |
| POST | /updateExchangeStatus | Update exchange |
| POST | /changePassword | Change password |
| GET | /adminDashboard | Admin dashboard |
| GET | /logout | Logout |

---

# Screenshots

| Preview | Description |
|---|---|
| <img width="1899" height="863" alt="image" src="https://github.com/user-attachments/assets/0c2e5270-1ec9-4426-9148-80ffd943d725" /> | Home Page |
| <img width="1892" height="865" alt="image" src="https://github.com/user-attachments/assets/19fd4241-c1af-4c08-aa20-74c30049e7c8" /> | User Dashboard |
| <img width="1897" height="865" alt="image" src="https://github.com/user-attachments/assets/3330eee2-a38f-455a-b80b-cc27a1d6bcde" /> | Admin Dashboard |

---

# Known Issues

| Issue | Area | Status |
|---|---|---|
| Registration form reset bug | Frontend | Open |
| Exchange status bug | DAO | Open |
| Hardcoded metrics | Admin UI | Open |
| Missing messaging endpoints | Feature | Incomplete |

---

# What I Learned

- Complete Spring MVC lifecycle
- Hibernate ORM fundamentals
- DAO architecture patterns
- State machine design
- Relational schema modeling
- Importance of service layers
- Transaction management
- Session authentication security risks

---

# License

MIT License

```text
Copyright (c) 2025

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files...
```

---

# Contact

**Heramb Chaudhari**

[![GitHub](https://img.shields.io/badge/GitHub-Heramb1221-black?style=for-the-badge&logo=github)](https://github.com/Heramb1221)

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Heramb%20Chaudhari-blue?style=for-the-badge&logo=linkedin)](https://www.linkedin.com/in/heramb-chaudhari)

[![Email](https://img.shields.io/badge/Email-hchaudhari1221%40gmail.com-red?style=for-the-badge&logo=gmail)](mailto:hchaudhari1221@gmail.com)
