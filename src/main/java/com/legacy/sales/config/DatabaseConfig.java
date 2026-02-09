package com.legacy.sales.config;

import com.mchange.v2.c3p0.ComboPooledDataSource;
import org.apache.log4j.Logger;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.jdbc.core.JdbcTemplate;

import javax.sql.DataSource;
import java.beans.PropertyVetoException;
import java.io.FileInputStream;
import java.io.IOException;
import java.util.Properties;

/**
 * Database configuration class
 * ISSUES:
 * - Hardcoded credentials (Security Issue)
 * - File system dependency (Cloud Blocker)
 * - C3P0 connection pool (Portability Blocker)
 * - Direct file system access (Containerization Blocker)
 * - No externalized configuration
 */
@Configuration
public class DatabaseConfig {
    
    private static final Logger logger = Logger.getLogger(DatabaseConfig.class);
    
    // SECURITY ISSUE: Hardcoded database credentials
    private static final String DB_HOST = "localhost";
    private static final String DB_PORT = "1433";
    private static final String DB_NAME = "SalesOrderDB";
    private static final String DB_USER = "sa";
    private static final String DB_PASSWORD = "Admin123!"; // Hardcoded password!
    
    // CLOUD BLOCKER: Hardcoded local file path
    private static final String CONFIG_FILE_PATH = "C:\\apps\\sales-order\\config\\database.properties";
    
    @Bean
    public DataSource dataSource() throws PropertyVetoException {
        // PORTABILITY BLOCKER: C3P0 instead of HikariCP or cloud-native solution
        ComboPooledDataSource dataSource = new ComboPooledDataSource();
        
        try {
            // CLOUD BLOCKER: Reading from local file system
            Properties props = loadPropertiesFromFile(CONFIG_FILE_PATH);
            
            String jdbcUrl = props.getProperty("db.url", 
                "jdbc:sqlserver://" + DB_HOST + ":" + DB_PORT + 
                ";databaseName=" + DB_NAME + ";integratedSecurity=false");
            
            dataSource.setDriverClass("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            dataSource.setJdbcUrl(jdbcUrl);
            dataSource.setUser(props.getProperty("db.user", DB_USER));
            dataSource.setPassword(props.getProperty("db.password", DB_PASSWORD));
            
            // SUSTAINABILITY ISSUE: Non-optimal connection pool settings
            dataSource.setMinPoolSize(10); // Too high for idle
            dataSource.setMaxPoolSize(100); // No dynamic scaling
            dataSource.setAcquireIncrement(5);
            dataSource.setMaxIdleTime(300);
            
            // CLOUD BLOCKER: No timeout configurations for cloud resilience
            dataSource.setCheckoutTimeout(30000);
            
            logger.info("Database connection pool initialized");
            
        } catch (Exception e) {
            logger.error("Failed to configure datasource", e);
            // SECURITY ISSUE: Logging sensitive information
            logger.error("Connection string: jdbc:sqlserver://" + DB_HOST + ":" + DB_PORT);
            throw new RuntimeException("Database configuration failed", e);
        }
        
        return dataSource;
    }
    
    @Bean
    public JdbcTemplate jdbcTemplate(DataSource dataSource) {
        return new JdbcTemplate(dataSource);
    }
    
    /**
     * CLOUD BLOCKER: Direct file system access
     * CONTAINERIZATION BLOCKER: Assumes specific file path exists
     */
    private Properties loadPropertiesFromFile(String filePath) {
        Properties props = new Properties();
        try {
            FileInputStream fis = new FileInputStream(filePath);
            props.load(fis);
            fis.close();
        } catch (IOException e) {
            logger.warn("Could not load properties file: " + filePath);
            // Fallback to defaults - but this won't work in containers!
        }
        return props;
    }
    
    /**
     * CLOUD BLOCKER: Manual database initialization
     * Should use cloud-native migration tools like Flyway/Liquibase
     */
    public void initializeDatabase() {
        logger.info("Initializing database schema...");
        // Direct DDL execution - not cloud-friendly
    }
}
