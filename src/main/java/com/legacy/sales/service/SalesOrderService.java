package com.legacy.sales.service;

import com.legacy.sales.dao.SalesOrderDAO;
import com.legacy.sales.model.SalesOrder;
import com.legacy.sales.util.FileLogger;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.io.*;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Date;
import java.util.List;
import java.util.Properties;

/**
 * Sales Order Service
 * ISSUES:
 * - Thread safety issues
 * - File system dependencies
 * - No transaction management
 * - Synchronous processing only
 */
@Service
public class SalesOrderService {
    
    private static final Logger logger = LoggerFactory.getLogger(SalesOrderService.class);

    private final SalesOrderDAO orderDAO;

    // SUSTAINABILITY ISSUE: Shared mutable state - not thread-safe
    private static int orderCounter = 0;

    // CLOUD BLOCKER: Local file system dependency
    private static final String EXPORT_PATH = "C:\\exports\\orders\\";
    private static final String ARCHIVE_PATH = "D:\\archive\\sales_orders\\";

    // Thread-safe date formatter using Java 8+ DateTimeFormatter
    private static final DateTimeFormatter dateFormatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
    
    public SalesOrderService(SalesOrderDAO orderDAO) {
        this.orderDAO = orderDAO;
    }
    
    /**
     * SUSTAINABILITY ISSUE: No transaction management
     * CLOUD BLOCKER: Synchronous processing only
     */
    public SalesOrder createOrder(SalesOrder order) {
        try {
            // SUSTAINABILITY: Not thread-safe
            orderCounter++;
            
            // Generate order number - SUSTAINABILITY: Not distributed-system friendly
            String orderNumber = generateOrderNumber();
            order.setOrderNumber(orderNumber);
            
            // Validate order - SUSTAINABILITY: No proper validation framework
            if (!validateOrder(order)) {
                throw new IllegalArgumentException("Invalid order data");
            }
            
            // Calculate totals - could fail without rollback
            calculateOrderTotals(order);
            
            // CLOUD BLOCKER: Write to local file system
            logOrderToFile(order);
            
            // Save to database - no transaction boundary
            // If this fails, file is already written!
            SalesOrder savedOrder = saveOrder(order);
            
            // CLOUD BLOCKER: Send notification via file
            createNotificationFile(savedOrder);
            
            return savedOrder;
            
        } catch (Exception e) {
            logger.error("Failed to create order", e);
            // SUSTAINABILITY: Poor error handling, no rollback
            throw new RuntimeException("Order creation failed", e);
        }
    }
    
    /**
     * CLOUD BLOCKER: File-based logging
     * CONTAINERIZATION BLOCKER: Hardcoded paths
     */
    private void logOrderToFile(SalesOrder order) {
        File logFile = new File(EXPORT_PATH + "orders_" +
                               dateFormatter.format(LocalDateTime.now()) + ".log");

        try (FileWriter writer = new FileWriter(logFile, true)) {
            // Using try-with-resources for proper resource management
            writer.write(order.toString() + "\n");
        } catch (IOException e) {
            logger.error("Failed to log order to file", e);
            // SUSTAINABILITY: Swallowing exception
        }
    }
    
    /**
     * SUSTAINABILITY: Not thread-safe counter
     * CLOUD BLOCKER: Single instance assumption
     */
    private synchronized String generateOrderNumber() {
        return "ORD-" + System.currentTimeMillis() + "-" + orderCounter;
    }
    
    /**
     * SUSTAINABILITY: Manual validation instead of framework
     */
    private boolean validateOrder(SalesOrder order) {
        if (order.getCustomerId() == null || order.getCustomerId() <= 0) {
            return false;
        }
        
        if (order.getTotalAmount() == null || 
            order.getTotalAmount().compareTo(BigDecimal.ZERO) <= 0) {
            return false;
        }
        
        // More validation would be needed
        return true;
    }
    
    /**
     * Calculate order totals
     */
    private void calculateOrderTotals(SalesOrder order) {
        // Business logic here
        if (order.getTotalAmount() == null) {
            order.setTotalAmount(BigDecimal.ZERO);
        }
    }
    
    /**
     * SUSTAINABILITY: Should use proper ORM/repository pattern
     */
    private SalesOrder saveOrder(SalesOrder order) {
        // Assuming DAO handles the insert
        return order;
    }
    
    /**
     * CLOUD BLOCKER: File-based inter-process communication
     * CONTAINERIZATION BLOCKER: Shared file system assumption
     */
    private void createNotificationFile(SalesOrder order) {
        File notificationDir = new File("C:\\notifications\\pending\\");
        if (!notificationDir.exists()) {
            notificationDir.mkdirs(); // PORTABILITY: May fail in containers
        }
        
        File notificationFile = new File(notificationDir, 
                                        "order_" + order.getOrderNumber() + ".txt");
        
        try (PrintWriter writer = new PrintWriter(notificationFile)) {
            writer.println("New Order: " + order.getOrderNumber());
            writer.println("Customer: " + order.getCustomerId());
            writer.println("Amount: " + order.getTotalAmount());
        } catch (FileNotFoundException e) {
            logger.error("Failed to create notification file", e);
        }
    }
    
    /**
     * CLOUD BLOCKER: Synchronous processing
     * SUSTAINABILITY: No async/event-driven pattern
     */
    public void processOrders(List<SalesOrder> orders) {
        for (SalesOrder order : orders) {
            try {
                // CLOUD BLOCKER: Long-running synchronous operation
                processOrder(order);
                
                // CLOUD BLOCKER: File-based state tracking
                markOrderAsProcessed(order.getOrderNumber());
                
            } catch (Exception e) {
                logger.error("Failed to process order: " + order.getOrderNumber(), e);
                // SUSTAINABILITY: Continues processing even after error
            }
        }
    }
    
    private void processOrder(SalesOrder order) throws InterruptedException {
        // Simulate processing
        Thread.sleep(1000); // CLOUD BLOCKER: Blocking call
        
        // Update status
        order.setOrderStatus("PROCESSED");
    }
    
    /**
     * CLOUD BLOCKER: File-based state management
     */
    private void markOrderAsProcessed(String orderNumber) {
        Properties props = new Properties();
        File stateFile = new File("C:\\state\\order_states.properties");
        
        try {
            if (stateFile.exists()) {
                FileInputStream fis = new FileInputStream(stateFile);
                props.load(fis);
                fis.close();
            }
            
            props.setProperty(orderNumber, "PROCESSED");
            
            FileOutputStream fos = new FileOutputStream(stateFile);
            props.store(fos, "Order processing states");
            fos.close();
            
        } catch (IOException e) {
            logger.error("Failed to update order state", e);
        }
    }
    
    /**
     * CLOUD BLOCKER: Archive to local file system
     */
    public void archiveOrder(Long orderId) throws IOException, SQLException {
        SalesOrder order = orderDAO.findById(orderId);
        
        if (order != null) {
            // CONTAINERIZATION BLOCKER: Local file system
            File archiveFile = new File(ARCHIVE_PATH + 
                                       order.getOrderNumber() + ".archive");
            
            // SUSTAINABILITY: Manual serialization
            try (ObjectOutputStream oos = new ObjectOutputStream(
                    new FileOutputStream(archiveFile))) {
                oos.writeObject(order);
            }
            
            // Delete from database - no transaction
            orderDAO.deleteOrder(order.getOrderNumber());
        }
    }
    
    /**
     * SECURITY ISSUE: Passes user input directly to DAO (SQL injection risk)
     */
    public List<SalesOrder> searchOrders(String customerName, String status, String dateFrom) {
        return orderDAO.searchOrders(customerName, status, dateFrom);
    }
    
    /**
     * CLOUD BLOCKER: Export to local CSV file
     * CONTAINERIZATION BLOCKER: Hardcoded export path
     */
    public String exportOrdersToCSV(List<SalesOrder> orders) throws IOException {
        String fileName = EXPORT_PATH + "orders_export_" + 
                         System.currentTimeMillis() + ".csv";
        
        File exportFile = new File(fileName);
        exportFile.getParentFile().mkdirs();
        
        try (PrintWriter writer = new PrintWriter(exportFile)) {
            // Write header
            writer.println("OrderNumber,CustomerID,OrderDate,Status,TotalAmount");
            
            // Write data
            for (SalesOrder order : orders) {
                String formattedDate = order.getOrderDate() != null
                    ? new java.text.SimpleDateFormat("yyyy-MM-dd").format(order.getOrderDate())
                    : "";
                writer.printf("%s,%d,%s,%s,%s%n",
                    order.getOrderNumber(),
                    order.getCustomerId(),
                    formattedDate,
                    order.getOrderStatus(),
                    order.getTotalAmount().toString());
            }
        }
        
        logger.info("Orders exported to: " + fileName);
        return fileName;
    }
}
