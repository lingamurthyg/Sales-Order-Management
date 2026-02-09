# Dockerfile for Legacy Sales Order System
# This Dockerfile demonstrates containerization challenges

FROM tomcat:8.5-jdk8

# BLOCKER: Requires full Tomcat (large image)
# BLOCKER: WAR deployment model

# Copy WAR file
COPY target/sales-order-management.war /usr/local/tomcat/webapps/

# BLOCKER: Assumes local filesystem exists
# These volumes would fail without proper configuration
VOLUME /logs/sales-app
VOLUME /exports/orders
VOLUME /archive/sales_orders

# BLOCKER: Fixed port (conflicts in orchestration)
EXPOSE 8080

# BLOCKER: No health check
# BLOCKER: No graceful shutdown
# BLOCKER: Assumes C: drive paths exist

# Environment variables that would need to be set:
# - Database connection details
# - File system paths
# - Port configurations
# - Credentials (currently hardcoded!)

CMD ["catalina.sh", "run"]

# ISSUES:
# 1. Large image size (Tomcat base)
# 2. WAR deployment adds complexity
# 3. Hardcoded paths in app won't work
# 4. No configuration externalization
# 5. No secrets management
# 6. Fixed port binding
# 7. No health checks
# 8. No metrics endpoint
# 9. No graceful shutdown
# 10. Requires Windows-specific paths that don't exist

# MODERNIZATION NEEDED:
# - Convert to Spring Boot with embedded server
# - Package as JAR instead of WAR
# - Use environment variables for config
# - Implement health checks (/actuator/health)
# - Use cloud storage instead of local files
# - Support dynamic port allocation
# - Add proper secrets management
