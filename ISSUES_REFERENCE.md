# Quick Reference: Issues by File

## Critical Security Issues

### SalesOrderDAO.java
- **Lines 30-32**: SQL Injection via string concatenation
- **Lines 47-52**: SQL Injection in dynamic query building  
- **Lines 76-85**: Direct JDBC with hardcoded credentials
- **Lines 120-130**: SQL Injection in delete method
- **CVE Risk**: CWE-89 (SQL Injection)

### DatabaseConfig.java
- **Lines 28-31**: Hardcoded database credentials
- **Line 48**: Hardcoded file path (C:\apps\sales-order\config)
- **Lines 40-45**: C3P0 connection pool (legacy, portability blocker)
- **CVE Risk**: CWE-798 (Hardcoded Credentials)

### SalesOrderController.java
- **Lines 90-95**: No authentication on createOrder endpoint
- **Lines 155-165**: SQL Injection via search parameters
- **Lines 180-190**: Path traversal in file deletion
- **Lines 200-215**: Command injection in backup function
- **Lines 230-245**: Insecure deserialization vulnerability
- **Lines 145-150**: XSS vulnerability (reflected input)
- **CVE Risk**: CWE-89, CWE-78, CWE-502, CWE-22, CWE-79

### AuthenticationFilter.java
- **Lines 22-23**: Hardcoded credentials (admin/admin123)
- **Lines 45-48**: Plaintext password logging
- **Lines 60-65**: Session fixation vulnerability
- **Lines 75-80**: Authentication bypass via debug parameter
- **CVE Risk**: CWE-798, CWE-306, CWE-384

### FileLogger.java
- **Lines 60-72**: MD5 hashing (weak cryptography)
- **Lines 77-82**: Weak random number generation
- **Lines 85-95**: Resource leaks (FileWriter not closed)
- **Lines 120-135**: Command injection via executeSystemCommand
- **CVE Risk**: CWE-327, CWE-338, CWE-404, CWE-78

### SalesOrderService.java
- **Lines 25-27**: Hardcoded file paths (C:\ and D:\)
- **Lines 38-42**: Non-thread-safe shared state
- **Lines 85-95**: File-based logging (cloud blocker)
- **Lines 180-195**: Synchronous processing only
- **Lines 210-225**: File-based state management

### pom.xml (Vulnerable Dependencies)
- **Line 28**: Servlet API 3.0.1 (old)
- **Lines 34-37**: Spring 4.3.9 (CVE-2018-11307, CVE-2018-1257)
- **Lines 48-52**: Log4j 1.2.17 (CVE-2017-5929, CVE-2019-17571)
- **Lines 54-57**: Commons Collections 3.2.1 (CVE-2015-7501 - Critical RCE)
- **Lines 59-62**: Commons FileUpload 1.3.1 (CVE-2016-1000031)
- **Lines 64-67**: Jackson 2.8.5 (CVE-2017-7525, CVE-2017-15095)
- **Lines 44-47**: MSSQL JDBC 6.1.0 (old version)

### application.properties
- **Lines 5-8**: Hardcoded database credentials
- **Lines 17-20**: Hardcoded file system paths
- **Lines 24-26**: API keys in plaintext
- **Line 29**: Hardcoded encryption key
- **Lines 38-42**: SMTP credentials in plaintext

### schema.sql (MSSQL Portability Blockers)
- **Lines 15-20**: IDENTITY syntax (MSSQL-specific)
- **Line 32**: DATETIME2 type (MSSQL-specific)
- **Line 33**: GETDATE() function (MSSQL-specific)
- **Line 67**: BIT type (MSSQL-specific)
- **Lines 85-95**: Stored procedure syntax (MSSQL-specific)
- **Lines 100-110**: Trigger syntax (MSSQL-specific)
- **Lines 140-145**: CONVERT function (MSSQL-specific)

### log4j.properties
- **Lines 1-3**: Log4j 1.x (vulnerable)
- **Line 12**: Hardcoded file path (C:/logs)
- **Line 24**: SQL debugging enabled (security risk)

---

## Issue Count by Category

### Security (Critical)
| Issue Type | Count | Files |
|------------|-------|-------|
| SQL Injection | 6 | SalesOrderDAO, SalesOrderController |
| Hardcoded Credentials | 8 | DatabaseConfig, AuthenticationFilter, application.properties |
| Command Injection | 2 | SalesOrderController, FileLogger |
| Insecure Deserialization | 1 | SalesOrderController |
| Path Traversal | 2 | SalesOrderController, FileLogger |
| Weak Cryptography | 1 | FileLogger |
| Missing Authentication | 7 | SalesOrderController (all endpoints) |
| Vulnerable Dependencies | 6 | pom.xml |

### Cloud Blockers
| Issue Type | Count | Files |
|------------|-------|-------|
| Hardcoded File Paths | 15 | Multiple |
| Direct DB Connection | 3 | DatabaseConfig, SalesOrderDAO |
| Synchronous Processing | 4 | SalesOrderService |
| Fixed Port Config | 2 | FileLogger, application.properties |
| File-based Logging | 5 | Multiple |

### Containerization Blockers  
| Issue Type | Count | Files |
|------------|-------|-------|
| WAR Packaging | 1 | pom.xml |
| Legacy Connection Pool | 1 | DatabaseConfig |
| Servlet API Usage | 3 | SalesOrderController |
| MSSQL-Specific Code | 12 | schema.sql |
| OS Commands | 2 | Multiple |

### Code Sustainability
| Issue Type | Count | Files |
|------------|-------|-------|
| Deprecated Date APIs | 23 | All model classes |
| Boilerplate Code | 200+ lines | All model classes |
| No Validation | 15 | All model classes |
| Thread Safety | 4 | SalesOrderService, FileLogger |
| Resource Leaks | 7 | FileLogger, SalesOrderDAO |

---

## Priority Ranking for Demonstration

### P0 - Show First (Critical Security)
1. ✅ SQL Injection in SalesOrderDAO.findByOrderNumber()
2. ✅ Hardcoded credentials in DatabaseConfig
3. ✅ Vulnerable Log4j 1.2.17 in pom.xml
4. ✅ Command injection in SalesOrderController.backupDatabase()
5. ✅ Insecure deserialization in SalesOrderController.importOrder()

### P1 - Show Second (Cloud/Container Blockers)
1. ✅ Hardcoded C:\ paths in multiple files
2. ✅ WAR packaging in pom.xml
3. ✅ C3P0 connection pool in DatabaseConfig
4. ✅ MSSQL-specific syntax in schema.sql
5. ✅ Synchronous processing in SalesOrderService

### P2 - Show Third (Sustainability)
1. ✅ java.util.Date usage in SalesOrder model
2. ✅ Boilerplate getters/setters
3. ✅ Missing validation annotations
4. ✅ Thread safety issues
5. ✅ Resource leak patterns

---

## Quick Stats

- **Total Files**: 12 Java files + 5 config files
- **Total Lines**: ~2,500
- **Critical Issues**: 20
- **High Issues**: 12
- **Medium Issues**: 15
- **Known CVEs**: 15+
- **Modernization Effort**: 16-20 weeks

---

## Testing Checklist for Concierto Platform

### Must Detect
- [ ] SQL Injection (6 instances)
- [ ] Hardcoded credentials (8 instances)
- [ ] Log4j 1.2.17 vulnerability
- [ ] Commons Collections 3.2.1 (CVE-2015-7501)
- [ ] Command injection
- [ ] Insecure deserialization
- [ ] Path traversal
- [ ] Weak MD5 hashing
- [ ] Missing authentication

### Should Detect
- [ ] Hardcoded file paths (15 instances)
- [ ] C3P0 connection pool
- [ ] WAR packaging
- [ ] MSSQL-specific SQL
- [ ] Fixed port configuration
- [ ] Synchronous processing
- [ ] Thread safety issues
- [ ] Resource leaks

### Nice to Detect
- [ ] Deprecated Date APIs
- [ ] Boilerplate code
- [ ] Missing validation
- [ ] Non-optimal connection pool settings
- [ ] Verbose logging configuration

---

## Files by Risk Level

### 🔴 Critical Risk
1. SalesOrderController.java (9 critical issues)
2. SalesOrderDAO.java (6 critical issues)
3. DatabaseConfig.java (3 critical issues)
4. pom.xml (6 vulnerable dependencies)
5. application.properties (5 hardcoded secrets)

### 🟡 High Risk
1. SalesOrderService.java (8 cloud blockers)
2. FileLogger.java (5 security issues)
3. AuthenticationFilter.java (4 security issues)
4. schema.sql (12 portability blockers)

### 🟢 Medium Risk
1. All model classes (sustainability issues)
2. log4j.properties (configuration issues)
3. web.xml (legacy servlet config)

This reference guide helps quickly navigate to specific issues when demonstrating the Concierto platform's detection capabilities.
