package com.legacy.sales.model;

import java.io.Serializable;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.Date;

/**
 * Sales Order entity
 * ISSUES:
 * - Uses java.util.Date (deprecated, should use java.time)
 * - No validation annotations
 * - Mutable state without defensive copying
 * - SQL Timestamp usage (legacy JDBC)
 */
public class SalesOrder implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    private Long orderId;
    private String orderNumber;
    private Long customerId;
    private Date orderDate; // SUSTAINABILITY: Should use LocalDateTime
    private String orderStatus;
    private BigDecimal totalAmount;
    private String shippingAddress;
    private String billingAddress;
    private String paymentMethod;
    private Timestamp createdDate; // SUSTAINABILITY: SQL types in domain model
    private Timestamp modifiedDate;
    private String createdBy;
    private String modifiedBy;
    
    // Legacy pattern: No-arg constructor required
    public SalesOrder() {
    }
    
    // SUSTAINABILITY ISSUE: Huge constructor - code smell
    public SalesOrder(Long orderId, String orderNumber, Long customerId, 
                     Date orderDate, String orderStatus, BigDecimal totalAmount,
                     String shippingAddress, String billingAddress, 
                     String paymentMethod, Timestamp createdDate, 
                     Timestamp modifiedDate, String createdBy, String modifiedBy) {
        this.orderId = orderId;
        this.orderNumber = orderNumber;
        this.customerId = customerId;
        this.orderDate = orderDate; // ISSUE: No defensive copy
        this.orderStatus = orderStatus;
        this.totalAmount = totalAmount;
        this.shippingAddress = shippingAddress;
        this.billingAddress = billingAddress;
        this.paymentMethod = paymentMethod;
        this.createdDate = createdDate;
        this.modifiedDate = modifiedDate;
        this.createdBy = createdBy;
        this.modifiedBy = modifiedBy;
    }
    
    // SUSTAINABILITY: Boilerplate getters/setters - should use Lombok
    public Long getOrderId() {
        return orderId;
    }
    
    public void setOrderId(Long orderId) {
        this.orderId = orderId;
    }
    
    public String getOrderNumber() {
        return orderNumber;
    }
    
    public void setOrderNumber(String orderNumber) {
        this.orderNumber = orderNumber;
    }
    
    public Long getCustomerId() {
        return customerId;
    }
    
    public void setCustomerId(Long customerId) {
        this.customerId = customerId;
    }
    
    public Date getOrderDate() {
        return orderDate; // SECURITY: No defensive copy
    }
    
    public void setOrderDate(Date orderDate) {
        this.orderDate = orderDate; // SECURITY: No defensive copy
    }
    
    public String getOrderStatus() {
        return orderStatus;
    }
    
    public void setOrderStatus(String orderStatus) {
        this.orderStatus = orderStatus; // SUSTAINABILITY: No validation
    }
    
    public BigDecimal getTotalAmount() {
        return totalAmount;
    }
    
    public void setTotalAmount(BigDecimal totalAmount) {
        this.totalAmount = totalAmount; // SUSTAINABILITY: No validation
    }
    
    public String getShippingAddress() {
        return shippingAddress;
    }
    
    public void setShippingAddress(String shippingAddress) {
        this.shippingAddress = shippingAddress;
    }
    
    public String getBillingAddress() {
        return billingAddress;
    }
    
    public void setBillingAddress(String billingAddress) {
        this.billingAddress = billingAddress;
    }
    
    public String getPaymentMethod() {
        return paymentMethod;
    }
    
    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }
    
    public Timestamp getCreatedDate() {
        return createdDate;
    }
    
    public void setCreatedDate(Timestamp createdDate) {
        this.createdDate = createdDate;
    }
    
    public Timestamp getModifiedDate() {
        return modifiedDate;
    }
    
    public void setModifiedDate(Timestamp modifiedDate) {
        this.modifiedDate = modifiedDate;
    }
    
    public String getCreatedBy() {
        return createdBy;
    }
    
    public void setCreatedBy(String createdBy) {
        this.createdBy = createdBy;
    }
    
    public String getModifiedBy() {
        return modifiedBy;
    }
    
    public void setModifiedBy(String modifiedBy) {
        this.modifiedBy = modifiedBy;
    }
    
    @Override
    public String toString() {
        // SECURITY ISSUE: May expose sensitive data in logs
        return "SalesOrder{" +
                "orderId=" + orderId +
                ", orderNumber='" + orderNumber + '\'' +
                ", customerId=" + customerId +
                ", orderDate=" + orderDate +
                ", orderStatus='" + orderStatus + '\'' +
                ", totalAmount=" + totalAmount +
                ", shippingAddress='" + shippingAddress + '\'' +
                ", billingAddress='" + billingAddress + '\'' +
                ", paymentMethod='" + paymentMethod + '\'' +
                '}';
    }
}
