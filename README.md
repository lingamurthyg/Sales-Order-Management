# Legacy Sales Order Management System

## Overview
A medium-sized legacy Java 8 enterprise application demonstrating typical patterns found in legacy systems requiring modernization. This codebase is specifically designed to showcase cloud compatibility blockers, containerization issues, security vulnerabilities, and code sustainability problems.

## Technology Stack
- **Language**: Java 8
- **Framework**: Spring 4.3.9 (vulnerable version)
- **Database**: Microsoft SQL Server
- **Build Tool**: Maven 3.x
- **Deployment**: WAR file to application server (Tomcat/Wildfly)
- **Logging**: Log4j 1.2.17 (vulnerable)

## Project Structure
```
sales-order-system/
├── pom.xml                          # Maven dependencies (with vulnerabilities)
├── src/
│   ├── main/
│   │   ├── java/com/legacy/sales/
│   │   │   ├── config/
│   │   │   │   └── DatabaseConfig.java      # Hardcoded credentials, file system deps
│   │   │   ├── controller/
│   │   │   │   └── SalesOrderController.java # Security vulnerabilities
│   │   │   ├── dao/
│   │   │   │   └── SalesOrderDAO.java       # SQL injection vulnerabilities
│   │   │   ├── model/
│   │   │   │   ├── Customer.java
│   │   │   │   ├── OrderItem.java
│   │   │   │   └── SalesOrder.java          # Deprecated APIs, boilerplate
│   │   │   ├── security/
│   │   │   │   └── AuthenticationFilter.java # Weak authentication
│   │   │   ├── service/
│   │   │   │   └── SalesOrderService.java   # Sync processing, file deps
│   │   │   └── util/
│   │   │       └── FileLogger.java          # Weak crypto, resource leaks
│   │   ├── resources/
│   │   │   ├── application.properties       # Hardcoded credentials
│   │   │   ├── log4j.properties            # Vulnerable config
│   │   │   └── schema.sql                  # MSSQL-specific DDL
│   │   └── webapp/WEB-INF/
│   │       └── web.xml                     # Legacy servlet config
│   └── test/java/                          # (Test structure)
├── ASSESSMENT_GUIDE.md                      # Comprehensive analysis for Concierto
└── README.md                               # This file
```

## Key Issues by Category

### 🚫 Cloud Compatibility Blockers (12 instances)
1. Hardcoded Windows file paths (C:\, D:\)
2. Direct database connection with localhost
3. Synchronous processing only
4. Fixed port configuration
5. File-based logging and state management
6. No cloud service integration

### 🚫 Containerization Blockers (8 instances)
1. WAR packaging requiring app server
2. C3P0 connection pool (legacy)
3. Direct servlet API usage
4. MSSQL-specific database syntax
5. OS-specific command execution
6. Hardcoded local paths

### 🔴 Security Vulnerabilities (13 Critical, 4 High)
1. **SQL Injection** - String concatenation in queries
2. **Hardcoded Credentials** - Passwords in source code
3. **Vulnerable Dependencies** - 15+ known CVEs
4. **Command Injection** - Direct OS command execution
5. **Insecure Deserialization** - readObject() vulnerability
6. **Path Traversal** - Unvalidated file operations
7. **Weak Cryptography** - MD5 hashing
8. **Missing Authentication** - Open endpoints
9. **XSS Vulnerabilities** - Unescaped output
10. **Credentials in Logs** - Plaintext passwords logged

### ⚠️ Code Sustainability Issues (23 instances)
1. Deprecated java.util.Date usage
2. Boilerplate getter/setter code
3. No input validation framework
4. Thread safety issues
5. Resource leaks
6. Non-optimal connection pooling

### 📦 Open Source Concerns
1. MSSQL Server (proprietary license)
2. C3P0 (unmaintained since 2019)
3. Log4j 1.x (end of life)

## Building the Application

### Prerequisites
```bash
- Java 8 JDK
- Maven 3.6+
- Microsoft SQL Server
```

### Build
```bash
cd sales-order-system
mvn clean package
```

This will produce `target/sales-order-management.war`

### Database Setup
```bash
# Run the schema.sql script in MSSQL Server
sqlcmd -S localhost -U sa -P YourPassword -i src/main/resources/schema.sql
```

### Deploy
Deploy the WAR file to Tomcat/Wildfly application server

## Using with Concierto Platform

### 1. Code Scanning
```bash
# Point Concierto to the source directory
concierto scan --path /path/to/sales-order-system
```

### 2. Expected Detection Results

#### Security Assessment
- **Critical**: 13 vulnerabilities
- **High**: 4 vulnerabilities  
- **Medium**: 3 vulnerabilities
- **CVE Exposure**: 15+ known CVEs in dependencies

#### Cloud Readiness
- **Score**: 2/10 (Critical)
- **Blockers**: 12 instances
- **Recommendation**: Major refactoring required

#### Containerization Score
- **Score**: 3/10 (High)
- **Blockers**: 8 instances
- **Recommendation**: Significant changes needed

#### Code Sustainability
- **Score**: 4/10 (Medium)
- **Issues**: Deprecated APIs, boilerplate, validation gaps
- **Recommendation**: Moderate refactoring

### 3. Sample Detection Rules

The platform should detect:

```yaml
# SQL Injection
Pattern: "SELECT .* WHERE .* = '" + variable
Files: SalesOrderDAO.java (3 methods)

# Hardcoded Credentials
Pattern: password.*=.*".*"
Files: DatabaseConfig.java, application.properties, AuthenticationFilter.java

# Cloud Blockers
Pattern: new File("C:\\")
Files: DatabaseConfig.java, FileLogger.java, SalesOrderService.java

# Vulnerable Dependencies
Dependency: log4j:log4j:1.2.17
CVEs: CVE-2017-5929, CVE-2019-17571

Dependency: commons-collections:commons-collections:3.2.1
CVEs: CVE-2015-7501 (Critical RCE)

Dependency: org.springframework:spring-webmvc:4.3.9
CVEs: CVE-2018-11307, CVE-2018-1257
```

### 4. Modernization Roadmap Generation

Concierto should generate a roadmap with:

1. **Phase 1**: Critical Security (2-3 weeks)
2. **Phase 2**: Spring Boot Migration (4-6 weeks)
3. **Phase 3**: Cloud Enablement (6-8 weeks)
4. **Phase 4**: Database Abstraction (4-6 weeks)
5. **Phase 5**: Code Quality (3-4 weeks)

**Total Estimated Effort**: 16-20 weeks

## Known Vulnerabilities (for Testing)

### CVE References
- **CVE-2015-7501**: Commons Collections deserialization RCE
- **CVE-2017-5929**: Log4j 1.x socket receiver vulnerability
- **CVE-2017-7525**: Jackson deserialization vulnerability
- **CVE-2018-11307**: Spring Framework RCE
- **CVE-2019-17571**: Log4j 1.x SocketServer vulnerability

### CWE References
- **CWE-89**: SQL Injection
- **CWE-78**: OS Command Injection
- **CWE-502**: Deserialization of Untrusted Data
- **CWE-798**: Use of Hard-coded Credentials
- **CWE-22**: Path Traversal
- **CWE-327**: Broken Cryptography
- **CWE-306**: Missing Authentication

## Files to Focus On

### For SQL Injection Demo
- `SalesOrderDAO.java` - Lines 30-45, 55-75, 140-160

### For Hardcoded Credentials Demo
- `DatabaseConfig.java` - Lines 28-31
- `application.properties` - Lines 5-8, 24-26
- `AuthenticationFilter.java` - Lines 22-23

### For Cloud Blocker Demo
- `SalesOrderService.java` - Lines 25-27, 85-95, 180-195
- `FileLogger.java` - Lines 20-22, 35-50
- `DatabaseConfig.java` - Lines 33, 48-60

### For Security Vulnerability Demo
- `SalesOrderController.java` - Lines 85-105, 150-170, 190-210
- `AuthenticationFilter.java` - Complete file
- `FileLogger.java` - Lines 55-70, 75-85

## Disclaimer
⚠️ **WARNING**: This codebase intentionally contains security vulnerabilities and anti-patterns. It is designed for assessment and demonstration purposes only. **DO NOT** deploy this application in production or use it to handle real data.

## Assessment Documentation
See `ASSESSMENT_GUIDE.md` for comprehensive analysis including:
- Detailed issue breakdown by category
- CVE mappings and severity ratings
- Modernization roadmap
- Detection rules for automated scanning
- Expected assessment scores

## License
This is demonstration code for the Concierto Platform assessment capabilities.

---

**Total Lines of Code**: ~2,500  
**Total Issues**: 40+ identified patterns  
**Security Vulnerabilities**: 20+  
**Cloud Blockers**: 12  
**Containerization Blockers**: 8  
**Modernization Effort**: 16-20 weeks
