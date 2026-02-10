package com.legacy.sales.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.legacy.sales.model.SalesOrder;
import com.legacy.sales.service.SalesOrderService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

/**
 * Sales Order Controller
 * ISSUES:
 * - No authentication/authorization
 * - CORS not configured
 * - XSS vulnerabilities
 * - No input validation
 * - Error messages expose internal details
 */
@Controller
@RequestMapping("/orders")
public class SalesOrderController {
    
    private static final Logger logger = LoggerFactory.getLogger(SalesOrderController.class);
    
    private final SalesOrderService orderService;
    private final ObjectMapper objectMapper;
    
    public SalesOrderController(SalesOrderService orderService) {
        this.orderService = orderService;
        this.objectMapper = new ObjectMapper();
    }
    
    /**
     * SECURITY ISSUE: No authentication required
     * SECURITY ISSUE: No authorization check
     * SUSTAINABILITY: Legacy servlet API usage
     */
    @RequestMapping(value = "/create", method = RequestMethod.POST)
    public void createOrder(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        try {
            // SECURITY: No CSRF protection
            // SECURITY: No content-type validation
            
            String requestBody = request.getReader().lines()
                    .reduce("", (accumulator, actual) -> accumulator + actual);
            
            SalesOrder order = objectMapper.readValue(requestBody, SalesOrder.class);
            
            // SECURITY: No input validation
            SalesOrder createdOrder = orderService.createOrder(order);
            
            // SECURITY: Detailed error info exposed
            response.setContentType("application/json");
            PrintWriter out = response.getWriter();
            out.print(objectMapper.writeValueAsString(createdOrder));
            out.flush();
            
        } catch (Exception e) {
            // SECURITY: Stack trace exposed to client
            logger.error("Error creating order", e);
            response.setStatus(500);
            response.getWriter().write("Error: " + e.getMessage() + 
                                      "\nCause: " + e.getCause());
        }
    }
    
    /**
     * SECURITY ISSUE: SQL Injection via search parameters
     * SECURITY ISSUE: No rate limiting
     */
    @RequestMapping(value = "/search", method = RequestMethod.GET)
    @ResponseBody
    public List<SalesOrder> searchOrders(
            @RequestParam(required = false) String customerName,
            @RequestParam(required = false) String status,
            @RequestParam(required = false) String dateFrom) {
        
        // SECURITY: Direct pass-through of user input to SQL
        logger.info("Search parameters: customerName=" + customerName + 
                   ", status=" + status + ", dateFrom=" + dateFrom);
        
        return orderService.searchOrders(customerName, status, dateFrom);
    }
    
    /**
     * SECURITY ISSUE: No access control
     * SECURITY ISSUE: Path traversal vulnerability
     */
    @RequestMapping(value = "/export", method = RequestMethod.GET)
    public void exportOrders(
            @RequestParam(required = false) String format,
            HttpServletRequest request,
            HttpServletResponse response) throws IOException {
        
        try {
            List<SalesOrder> orders = orderService.searchOrders(null, null, null);
            
            // SECURITY: No validation of format parameter
            if ("csv".equalsIgnoreCase(format)) {
                String fileName = orderService.exportOrdersToCSV(orders);
                
                // SECURITY: Exposes internal file paths
                response.getWriter().write("Export completed: " + fileName);
            } else {
                // SECURITY: XSS vulnerability - reflects user input
                response.getWriter().write("Unsupported format: " + format);
            }
            
        } catch (Exception e) {
            // SECURITY: Internal error details exposed
            response.getWriter().write("Export failed: " + e.toString());
        }
    }
    
    /**
     * SECURITY ISSUE: Mass assignment vulnerability
     * SUSTAINABILITY: No DTO pattern
     */
    @RequestMapping(value = "/update/{orderNumber}", method = RequestMethod.POST)
    @ResponseBody
    public SalesOrder updateOrder(
            @PathVariable String orderNumber,
            @RequestBody SalesOrder order) {
        
        // SECURITY: orderNumber not validated
        // SECURITY: No authorization check - any user can update any order
        // SUSTAINABILITY: Direct entity binding
        
        logger.info("Updating order: " + orderNumber);
        
        // Business logic would go here
        return order;
    }
    
    /**
     * SECURITY ISSUE: Information disclosure
     * SECURITY ISSUE: No authentication
     */
    @RequestMapping(value = "/admin/stats", method = RequestMethod.GET)
    @ResponseBody
    public String getSystemStats() {
        // SECURITY: Exposes system information
        Runtime runtime = Runtime.getRuntime();
        
        StringBuilder stats = new StringBuilder();
        stats.append("System Statistics:\n");
        stats.append("Total Memory: ").append(runtime.totalMemory()).append("\n");
        stats.append("Free Memory: ").append(runtime.freeMemory()).append("\n");
        stats.append("Max Memory: ").append(runtime.maxMemory()).append("\n");
        stats.append("Available Processors: ").append(runtime.availableProcessors()).append("\n");
        stats.append("Java Version: ").append(System.getProperty("java.version")).append("\n");
        stats.append("OS: ").append(System.getProperty("os.name")).append("\n");
        
        // SECURITY: No access control on sensitive endpoint
        return stats.toString();
    }
    
    /**
     * SECURITY ISSUE: Arbitrary file deletion
     * SECURITY ISSUE: Path traversal vulnerability
     */
    @RequestMapping(value = "/delete-file", method = RequestMethod.POST)
    public void deleteFile(@RequestParam String fileName, HttpServletResponse response) 
            throws IOException {
        
        try {
            // SECURITY: No path validation - path traversal attack possible
            java.io.File file = new java.io.File(fileName);
            
            if (file.delete()) {
                response.getWriter().write("File deleted: " + fileName);
            } else {
                response.getWriter().write("Failed to delete: " + fileName);
            }
            
        } catch (Exception e) {
            // SECURITY: Stack trace exposed
            e.printStackTrace();
            response.getWriter().write("Error: " + e.getMessage());
        }
    }
    
    /**
     * SECURITY ISSUE: Command injection vulnerability
     * CLOUD BLOCKER: Direct OS command execution
     */
    @RequestMapping(value = "/backup", method = RequestMethod.POST)
    public void backupDatabase(@RequestParam String backupName, 
                              HttpServletResponse response) throws IOException {
        
        try {
            // SECURITY: Command injection - user input in system command
            String command = "sqlcmd -S localhost -d SalesOrderDB -Q \"BACKUP DATABASE SalesOrderDB TO DISK = 'C:\\backups\\" + backupName + ".bak'\"";
            
            // CLOUD BLOCKER: OS-specific command execution
            Process process = Runtime.getRuntime().exec(command);
            int exitCode = process.waitFor();
            
            response.getWriter().write("Backup completed with exit code: " + exitCode);
            
        } catch (Exception e) {
            logger.error("Backup failed", e);
            response.getWriter().write("Backup failed: " + e.getMessage());
        }
    }
    
    /**
     * SECURITY ISSUE: Deserialization vulnerability
     */
    @RequestMapping(value = "/import", method = RequestMethod.POST)
    public void importOrder(@RequestParam String data, HttpServletResponse response) 
            throws Exception {
        
        try {
            // SECURITY: Unsafe deserialization of user-provided data
            byte[] bytes = java.util.Base64.getDecoder().decode(data);
            java.io.ObjectInputStream ois = new java.io.ObjectInputStream(
                new java.io.ByteArrayInputStream(bytes));
            
            Object obj = ois.readObject(); // CRITICAL VULNERABILITY
            ois.close();
            
            response.getWriter().write("Import successful");
            
        } catch (Exception e) {
            response.getWriter().write("Import failed: " + e.toString());
        }
    }
}
