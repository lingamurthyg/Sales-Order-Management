package com.legacy.sales.config;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.jdbc.core.JdbcTemplate;

import javax.sql.DataSource;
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
    
    private static final Logger logger = LoggerFactory.getLogger(DatabaseConfig.class);

    // SECURITY ISSUE: Hardcoded database credentials
    private static final String DB_HOST = "localhost";
    private static final String DB_PORT = "1433";
    private static final String DB_NAME = "SalesOrderDB";
    private static final String DB_USER = "sa";
    private static final String DB_PASSWORD = "Admin123!"; // Hardcoded password!

    // CLOUD BLOCKER: Hardcoded local file path
    private static final String CONFIG_FILE_PATH = "C:\\apps\\sales-order\\config\\database.properties";

    @Bean
    public DataSource dataSource() {
        // Using HikariCP - modern, high-performance connection pool
        HikariConfig config = new HikariConfig();

        try {
            // CLOUD BLOCKER: Reading from local file system
            Properties props = loadPropertiesFromFile(CONFIG_FILE_PATH);

            String jdbcUrl = props.getProperty("db.url",
                "jdbc:sqlserver://" + DB_HOST + ":" + DB_PORT +
                ";databaseName=" + DB_NAME + ";integratedSecurity=false;encrypt=true;trustServerCertificate=true");

            config.setJdbcUrl(jdbcUrl);
            config.setUsername(props.getProperty("db.user", DB_USER));
            config.setPassword(props.getProperty("db.password", DB_PASSWORD));
            config.setDriverClassName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

            // Optimized connection pool settings for HikariCP
            config.setMinimumIdle(5);
            config.setMaximumPoolSize(20);
            config.setConnectionTimeout(30000);
            config.setIdleTimeout(600000);
            config.setMaxLifetime(1800000);

            logger.info("HikariCP connection pool initialized");

        } catch (Exception e) {
            logger.error("Failed to configure datasource", e);
            throw new RuntimeException("Database configuration failed", e);
        }

        return new HikariDataSource(config);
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
        try (FileInputStream fis = new FileInputStream(filePath)) {
            props.load(fis);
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
