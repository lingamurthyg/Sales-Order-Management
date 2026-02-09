package com.legacy.sales.util;

import org.apache.log4j.Logger;

import java.io.*;
import java.net.ServerSocket;
import java.security.MessageDigest;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Random;

/**
 * Utility class with various helper methods
 * ISSUES:
 * - Insecure cryptography
 * - Resource leaks
 * - Thread safety issues
 * - Hardcoded ports
 */
public class FileLogger {
    
    private static final Logger logger = Logger.getLogger(FileLogger.class);
    
    // CLOUD BLOCKER: Hardcoded file paths
    private static final String LOG_DIR = "C:\\logs\\sales-app\\";
    private static final String TEMP_DIR = "C:\\temp\\";
    
    // SUSTAINABILITY: Not thread-safe
    private static SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
    
    // CLOUD BLOCKER: Fixed port for inter-process communication
    private static final int IPC_PORT = 9876;
    
    /**
     * CLOUD BLOCKER: File-based logging
     * CONTAINERIZATION BLOCKER: Hardcoded paths
     */
    public static void log(String message) {
        File logFile = new File(LOG_DIR + "application.log");
        
        try {
            // SUSTAINABILITY: Creates directory if not exists - may fail in containers
            logFile.getParentFile().mkdirs();
            
            // SUSTAINABILITY: Resource leak - FileWriter not closed properly
            FileWriter writer = new FileWriter(logFile, true);
            writer.write(sdf.format(new Date()) + " - " + message + "\n");
            writer.flush();
            // RESOURCE LEAK: writer not closed
            
        } catch (IOException e) {
            System.err.println("Failed to write log: " + e.getMessage());
        }
    }
    
    /**
     * SECURITY ISSUE: Weak hashing algorithm (MD5)
     * SECURITY ISSUE: No salt
     */
    public static String hashPassword(String password) {
        try {
            // SECURITY: MD5 is cryptographically broken
            MessageDigest md = MessageDigest.getInstance("MD5");
            byte[] hash = md.digest(password.getBytes());
            
            StringBuilder hexString = new StringBuilder();
            for (byte b : hash) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) hexString.append('0');
                hexString.append(hex);
            }
            
            return hexString.toString();
            
        } catch (Exception e) {
            logger.error("Hash failed", e);
            return null;
        }
    }
    
    /**
     * SECURITY ISSUE: Predictable random number generation
     */
    public static String generateSessionId() {
        // SECURITY: java.util.Random is not cryptographically secure
        Random random = new Random();
        return "SESSION-" + random.nextInt(999999);
    }
    
    /**
     * CLOUD BLOCKER: Creates temp files in fixed location
     * CONTAINERIZATION BLOCKER: Hardcoded temp directory
     */
    public static File createTempFile(String prefix, String suffix) throws IOException {
        File tempDir = new File(TEMP_DIR);
        if (!tempDir.exists()) {
            tempDir.mkdirs(); // May fail in read-only containers
        }
        
        // SUSTAINABILITY: No cleanup mechanism
        return File.createTempFile(prefix, suffix, tempDir);
    }
    
    /**
     * CLOUD BLOCKER: Opens server socket on fixed port
     * PORTABILITY BLOCKER: Port may be in use
     */
    public static ServerSocket createIPCSocket() throws IOException {
        // CLOUD BLOCKER: Hardcoded port
        // PORTABILITY: Port conflict in multi-instance deployments
        return new ServerSocket(IPC_PORT);
    }
    
    /**
     * SUSTAINABILITY: Inefficient file reading
     * RESOURCE LEAK: Streams not properly closed
     */
    public static String readFile(String filePath) throws IOException {
        // SUSTAINABILITY: Reads entire file into memory
        FileInputStream fis = new FileInputStream(filePath);
        BufferedReader reader = new BufferedReader(new InputStreamReader(fis));
        
        StringBuilder content = new StringBuilder();
        String line;
        
        while ((line = reader.readLine()) != null) {
            content.append(line).append("\n");
        }
        
        // RESOURCE LEAK: reader and fis not closed in finally block
        return content.toString();
    }
    
    /**
     * SECURITY ISSUE: Path traversal vulnerability
     */
    public static boolean deleteFileByName(String fileName) {
        // SECURITY: No path validation
        File file = new File(LOG_DIR + fileName);
        return file.delete();
    }
    
    /**
     * CLOUD BLOCKER: Executes system commands
     * SECURITY: Command injection if used with user input
     */
    public static String executeSystemCommand(String command) {
        try {
            // PORTABILITY: OS-specific command execution
            Process process = Runtime.getRuntime().exec(command);
            
            BufferedReader reader = new BufferedReader(
                new InputStreamReader(process.getInputStream()));
            
            StringBuilder output = new StringBuilder();
            String line;
            
            while ((line = reader.readLine()) != null) {
                output.append(line).append("\n");
            }
            
            process.waitFor();
            return output.toString();
            
        } catch (Exception e) {
            logger.error("Command execution failed", e);
            return null;
        }
    }
    
    /**
     * CLOUD BLOCKER: Checks disk space on local file system
     */
    public static long getAvailableDiskSpace() {
        File root = new File("C:\\");
        return root.getFreeSpace();
    }
    
    /**
     * SUSTAINABILITY: Stores state in local properties file
     * CLOUD BLOCKER: Not suitable for distributed systems
     */
    public static void saveApplicationState(String key, String value) {
        try {
            File stateFile = new File(LOG_DIR + "app.state");
            java.util.Properties props = new java.util.Properties();
            
            if (stateFile.exists()) {
                FileInputStream fis = new FileInputStream(stateFile);
                props.load(fis);
                fis.close();
            }
            
            props.setProperty(key, value);
            
            FileOutputStream fos = new FileOutputStream(stateFile);
            props.store(fos, "Application State");
            fos.close();
            
        } catch (IOException e) {
            logger.error("Failed to save state", e);
        }
    }
}
