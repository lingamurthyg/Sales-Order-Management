package com.legacy.sales.security;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Base64;

/**
 * Authentication Filter
 * ISSUES:
 * - Weak authentication mechanism
 * - Session fixation vulnerability
 * - No HTTPS enforcement
 * - Credentials in logs
 */
public class AuthenticationFilter implements Filter {
    
    private static final Logger logger = LoggerFactory.getLogger(AuthenticationFilter.class);
    
    // SECURITY: Hardcoded credentials
    private static final String ADMIN_USER = "admin";
    private static final String ADMIN_PASSWORD = "admin123"; // Weak password!
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        logger.info("Authentication filter initialized");
    }
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, 
                        FilterChain chain) throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        
        String authHeader = httpRequest.getHeader("Authorization");
        
        if (authHeader != null && authHeader.startsWith("Basic ")) {
            try {
                // SECURITY: Basic auth without HTTPS
                String base64Credentials = authHeader.substring("Basic ".length());
                String credentials = new String(Base64.getDecoder().decode(base64Credentials));
                
                String[] values = credentials.split(":", 2);
                String username = values[0];
                String password = values[1];
                
                // SECURITY: Credentials logged in plaintext
                logger.info("Login attempt: " + username + " / " + password);
                
                if (authenticate(username, password)) {
                    // SECURITY: Session fixation vulnerability
                    HttpSession session = httpRequest.getSession(true);
                    session.setAttribute("username", username);
                    session.setAttribute("authenticated", true);
                    
                    // SECURITY: No session timeout configured
                    session.setMaxInactiveInterval(-1); // Never expires!
                    
                    chain.doFilter(request, response);
                    return;
                }
                
            } catch (Exception e) {
                logger.error("Authentication error", e);
            }
        }
        
        // SECURITY: Weak authentication bypass
        if (httpRequest.getParameter("debug") != null) {
            // CRITICAL: Debug parameter bypasses authentication!
            chain.doFilter(request, response);
            return;
        }
        
        httpResponse.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
        httpResponse.getWriter().write("Unauthorized");
    }
    
    /**
     * SECURITY: Weak authentication logic
     * SECURITY: Timing attack vulnerability
     */
    private boolean authenticate(String username, String password) {
        // SECURITY: Simple string comparison (timing attack)
        if (ADMIN_USER.equals(username) && ADMIN_PASSWORD.equals(password)) {
            return true;
        }
        
        // SECURITY: Default credentials check
        if ("guest".equals(username) && "guest".equals(password)) {
            return true;
        }
        
        return false;
    }
    
    @Override
    public void destroy() {
        logger.info("Authentication filter destroyed");
    }
}
