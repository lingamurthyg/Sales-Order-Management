package com.legacy.sales.dao;

import com.legacy.sales.model.SalesOrder;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Sales Order DAO
 * ISSUES:
 * - SQL Injection vulnerabilities
 * - Resource leaks
 * - No connection pooling optimization
 * - Direct JDBC usage (not cloud-native)
 */
@Repository
public class SalesOrderDAO {
    
    private static final Logger logger = LoggerFactory.getLogger(SalesOrderDAO.class);
    
    private final JdbcTemplate jdbcTemplate;
    
    // CLOUD BLOCKER: Direct connection management
    private Connection connection;
    
    public SalesOrderDAO(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }
    
    /**
     * SECURITY ISSUE: SQL Injection vulnerability - string concatenation
     */
    public SalesOrder findByOrderNumber(String orderNumber) {
        String sql = "SELECT * FROM sales_orders WHERE order_number = '" + orderNumber + "'";
        
        try {
            // SECURITY: Vulnerable to SQL injection
            List<SalesOrder> orders = jdbcTemplate.query(sql, new SalesOrderRowMapper());
            return orders.isEmpty() ? null : orders.get(0);
        } catch (Exception e) {
            logger.error("Error finding order: " + orderNumber, e);
            return null;
        }
    }
    
    /**
     * SECURITY ISSUE: Dynamic SQL with user input
     */
    public List<SalesOrder> searchOrders(String customerName, String status, String dateFrom) {
        StringBuilder sql = new StringBuilder("SELECT * FROM sales_orders WHERE 1=1");
        
        // SECURITY: SQL Injection through string concatenation
        if (customerName != null && !customerName.isEmpty()) {
            sql.append(" AND customer_name LIKE '%" + customerName + "%'");
        }
        
        if (status != null && !status.isEmpty()) {
            sql.append(" AND order_status = '" + status + "'");
        }
        
        if (dateFrom != null) {
            sql.append(" AND order_date >= '" + dateFrom + "'");
        }
        
        logger.info("Executing query: " + sql.toString()); // SECURITY: Logging user input
        
        return jdbcTemplate.query(sql.toString(), new SalesOrderRowMapper());
    }
    
    /**
     * PORTABILITY BLOCKER: Direct JDBC with resource leak
     * SUSTAINABILITY ISSUE: Manual resource management
     */
    public List<SalesOrder> getAllOrdersWithDirectJDBC() throws SQLException {
        List<SalesOrder> orders = new ArrayList<>();
        
        // CLOUD BLOCKER: Hardcoded connection details
        String url = "jdbc:sqlserver://localhost:1433;databaseName=SalesOrderDB";
        String user = "sa";
        String password = "Admin123!";
        
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;
        
        try {
            // PORTABILITY BLOCKER: Direct JDBC connection
            conn = DriverManager.getConnection(url, user, password);
            stmt = conn.createStatement();
            
            // SUSTAINABILITY: Should use prepared statements
            rs = stmt.executeQuery("SELECT * FROM sales_orders");
            
            while (rs.next()) {
                SalesOrder order = new SalesOrder();
                order.setOrderId(rs.getLong("order_id"));
                order.setOrderNumber(rs.getString("order_number"));
                order.setCustomerId(rs.getLong("customer_id"));
                order.setOrderDate(rs.getTimestamp("order_date"));
                order.setOrderStatus(rs.getString("order_status"));
                order.setTotalAmount(rs.getBigDecimal("total_amount"));
                orders.add(order);
            }
        } catch (SQLException e) {
            logger.error("Database error", e);
            throw e;
        } finally {
            // SUSTAINABILITY ISSUE: Verbose resource cleanup
            if (rs != null) try { rs.close(); } catch (SQLException e) { }
            if (stmt != null) try { stmt.close(); } catch (SQLException e) { }
            if (conn != null) try { conn.close(); } catch (SQLException e) { }
        }
        
        return orders;
    }
    
    /**
     * SECURITY ISSUE: Using Statement instead of PreparedStatement
     */
    public int deleteOrder(String orderNumber) throws SQLException {
        String sql = "DELETE FROM sales_orders WHERE order_number = '" + orderNumber + "'";
        
        Statement stmt = null;
        try {
            // RESOURCE LEAK: Connection not properly managed
            if (connection == null || connection.isClosed()) {
                connection = getConnection();
            }
            
            stmt = connection.createStatement();
            return stmt.executeUpdate(sql); // SQL Injection vulnerable
            
        } finally {
            // RESOURCE LEAK: Statement not closed in all paths
            if (stmt != null) {
                stmt.close();
            }
        }
    }
    
    /**
     * CLOUD BLOCKER: Direct connection creation
     */
    private Connection getConnection() throws SQLException {
        String url = "jdbc:sqlserver://localhost:1433;databaseName=SalesOrderDB";
        return DriverManager.getConnection(url, "sa", "Admin123!");
    }
    
    /**
     * SUSTAINABILITY: Proper use of prepared statement (BOOSTER)
     */
    public SalesOrder findById(Long orderId) {
        String sql = "SELECT * FROM sales_orders WHERE order_id = ?";
        
        try {
            List<SalesOrder> orders = jdbcTemplate.query(sql, 
                new Object[]{orderId}, 
                new SalesOrderRowMapper());
            return orders.isEmpty() ? null : orders.get(0);
        } catch (Exception e) {
            logger.error("Error finding order by ID: " + orderId, e);
            return null;
        }
    }
    
    /**
     * CLOUD BLOCKER: Batch operations without timeout
     * SUSTAINABILITY: No retry logic
     */
    public void batchInsertOrders(List<SalesOrder> orders) {
        String sql = "INSERT INTO sales_orders (order_number, customer_id, order_date, " +
                     "order_status, total_amount) VALUES (?, ?, ?, ?, ?)";
        
        // SUSTAINABILITY: Large batch without chunking
        jdbcTemplate.batchUpdate(sql, orders, orders.size(), 
            (PreparedStatement ps, SalesOrder order) -> {
                ps.setString(1, order.getOrderNumber());
                ps.setLong(2, order.getCustomerId());
                ps.setTimestamp(3, new Timestamp(order.getOrderDate().getTime()));
                ps.setString(4, order.getOrderStatus());
                ps.setBigDecimal(5, order.getTotalAmount());
            });
    }
    
    /**
     * Row mapper implementation
     */
    private static class SalesOrderRowMapper implements RowMapper<SalesOrder> {
        @Override
        public SalesOrder mapRow(ResultSet rs, int rowNum) throws SQLException {
            SalesOrder order = new SalesOrder();
            order.setOrderId(rs.getLong("order_id"));
            order.setOrderNumber(rs.getString("order_number"));
            order.setCustomerId(rs.getLong("customer_id"));
            order.setOrderDate(rs.getTimestamp("order_date"));
            order.setOrderStatus(rs.getString("order_status"));
            order.setTotalAmount(rs.getBigDecimal("total_amount"));
            order.setShippingAddress(rs.getString("shipping_address"));
            order.setBillingAddress(rs.getString("billing_address"));
            order.setPaymentMethod(rs.getString("payment_method"));
            order.setCreatedDate(rs.getTimestamp("created_date"));
            order.setModifiedDate(rs.getTimestamp("modified_date"));
            order.setCreatedBy(rs.getString("created_by"));
            order.setModifiedBy(rs.getString("modified_by"));
            return order;
        }
    }
}
